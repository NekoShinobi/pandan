<script lang="ts">
  import Check from "lucide-svelte/icons/check";
  import Bookmark from "lucide-svelte/icons/bookmark";
  import MessageCircle from "lucide-svelte/icons/message-circle";
  import RefreshCw from "lucide-svelte/icons/refresh-cw";
  import X from "lucide-svelte/icons/x";
  import { onMount } from "svelte";
  import {
    fetchWidgetCapabilities,
    fetchWidgetData,
    fetchRssReader,
    fetchYoutubeReader,
    setRssItemSaved,
    updateDashboardWidgetConfig,
    type DashboardWidget,
    type RssSubscription,
    type WidgetData,
    type WidgetDataItem,
    type YoutubeGroup,
  } from "#lib/api.js";

  let {
    widget,
    highlightColor,
    onUpdate,
    onToast,
    onOpenCalendarDate,
    onRegisterEditor,
  }: {
    widget: DashboardWidget;
    highlightColor: string;
    onUpdate: (widget: DashboardWidget) => void;
    onToast: (message: string) => void;
    onOpenCalendarDate: (date: string) => void;
    onRegisterEditor?: (editor?: () => void) => void;
  } = $props();

  const remoteKinds = new Set([
    "youtube",
    "rss",
    "reddit",
    "stocks",
    "releases",
    "streams",
  ]);
  const dataKinds = new Set([...remoteKinds, "bible-verse"]);
  const widgetNames: Record<string, string> = {
    youtube: "YouTube uploads",
    rss: "RSS feeds",
    reddit: "Reddit",
    stocks: "Stock tickers",
    calendar: "Calendar",
    clock: "Clock",
    iframe: "Custom iframe",
    html: "Custom HTML",
    releases: "Code releases",
    streams: "Live channels",
    "bible-verse": "Bible Verse",
  };
  const calendarWeekdays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  type CalendarMonthDay = {
    key: string;
    label: string;
    dayNumber: number;
    currentMonth: boolean;
    today: boolean;
    eventCount: number;
  };

  let data = $state.raw<WidgetData | null>(null);
  let loading = $state(false);
  let loadError = $state("");
  /** A reload with provider data already on screen, which must not blank the widget. */
  let refreshing = $state(false);
  let saving = $state(false);
  let formError = $state("");
  let secretStorageEnabled = $state(false);
  let configDialog = $state<HTMLDialogElement>();
  let draftTitle = $state("");
  let listPrimary = $state("");
  let listSecondary = $state("");
  let textPrimary = $state("");
  let textSecondary = $state("");
  let selectValue = $state("");
  let toggleValue = $state(false);
  let secretValue = $state("");
  let clearSecret = $state(false);
  let rssSubscriptions = $state.raw<RssSubscription[]>([]);
  let rssSubscriptionsLoading = $state(false);
  let rssSubscriptionsError = $state("");
  let rssSelectedSubscriptionIds = $state<string[]>([]);
  let rssLimit = $state(24);
  let rssDensity = $state<"compact" | "comfortable">("compact");
  let rssSavingItemId = $state("");
  let youtubeGroups = $state.raw<YoutubeGroup[]>([]);
  let youtubeSubscriptionCount = $state(0);
  let youtubeOptionsLoading = $state(false);
  let youtubeOptionsError = $state("");
  let youtubeScope = $state("");
  let youtubeLimit = $state(10);
  let youtubeDisplayStyle = $state<"grid" | "table">("grid");
  let now = $state(new Date());

  let isRemote = $derived(remoteKinds.has(widget.kind));
  let isDataBacked = $derived(dataKinds.has(widget.kind));
  let displayName = $derived(
    typeof widget.config.title === "string" && widget.config.title.trim()
      ? widget.config.title.trim()
      : (widgetNames[widget.kind] ?? "Widget"),
  );
  let isConfigured = $derived.by(() => {
    const config = widget.config;
    switch (widget.kind) {
      case "youtube":
        return hasText(config.youtube_scope);
      case "rss":
        return hasList(config.subscription_ids) || hasList(config.urls);
      case "reddit":
        return hasText(config.subreddit);
      case "stocks":
        return hasList(config.symbols);
      case "clock":
        return hasList(config.timezones);
      case "iframe":
        return typeof config.url === "string" && isSafeIframeUrl(config.url);
      case "html":
        return hasText(config.source);
      case "releases":
        return hasList(config.repositories);
      case "streams":
        return (
          hasList(config.twitch_channels) ||
          hasList(config.kick_channels) ||
          hasList(config.channels)
        );
      default:
        return true;
    }
  });
  let visibleItems = $derived(
    data?.items.slice(
      0,
      widget.kind === "youtube"
        ? Math.min(40, Math.max(1, Number(widget.config.limit) || 10))
        : widget.size === "compact"
          ? 3
          : widget.size === "standard"
            ? 5
            : 10,
    ) ?? [],
  );
  let configuredTimezones = $derived(
    stringArray(widget.config.timezones).slice(0, 8),
  );
  let calendarEvents = $derived(
    stringArray(widget.config.events)
      .map(parseCalendarEvent)
      .filter(
        (event): event is { date: string; title: string } => event !== null,
      )
      .sort((a, b) => a.date.localeCompare(b.date)),
  );
  let calendarMonthDays = $derived(buildCalendarMonthDays(now, calendarEvents));
  let calendarMonthLabel = $derived(
    new Intl.DateTimeFormat("en", {
      month: "long",
      year: "numeric",
    }).format(now),
  );
  let calendarMonthEventCount = $derived(
    calendarMonthDays
      .filter((day) => day.currentMonth)
      .reduce((count, day) => count + day.eventCount, 0),
  );
  let htmlDocument = $derived(
    `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><style>:root{--highlight-base:${highlightColor}}html{color-scheme:dark}body{margin:0;padding:18px;background:oklch(0.2 0.01 155);color:oklch(0.94 0.01 155);font:15px/1.55 ui-sans-serif,system-ui}a{color:inherit}@supports(color:oklch(from red l c h)){body{background:oklch(from var(--highlight-base) 0.2 min(c,0.01) calc(h + 10));color:oklch(from var(--highlight-base) 0.94 min(c,0.01) calc(h + 10))}}</style>${String(widget.config.source ?? "")}`,
  );

  onMount(() => {
    if (widget.kind !== "bible-verse") onRegisterEditor?.(openConfig);
    const timer = window.setInterval(() => {
      now = new Date();
      if (
        widget.kind === "bible-verse" &&
        data?.items[0]?.published_at !== now.toISOString().slice(0, 10)
      ) {
        void loadData();
      }
    }, 30_000);
    if (isDataBacked && isConfigured) void loadData();
    const rssTimer = window.setInterval(() => {
      if (
        widget.kind === "rss" &&
        isConfigured &&
        document.visibilityState === "visible"
      ) {
        void loadData();
      }
    }, 5 * 60_000);
    return () => {
      if (widget.kind !== "bible-verse") onRegisterEditor?.();
      window.clearInterval(timer);
      window.clearInterval(rssTimer);
    };
  });

  function captureConfigDialog(node: HTMLDialogElement) {
    configDialog = node;
    return () => {
      configDialog = undefined;
    };
  }

  function stringArray(value: unknown): string[] {
    return Array.isArray(value)
      ? value.filter((item): item is string => typeof item === "string")
      : [];
  }

  function hasList(value: unknown) {
    return stringArray(value).some((item) => item.trim().length > 0);
  }

  function hasText(value: unknown) {
    return typeof value === "string" && value.trim().length > 0;
  }

  function lines(value: unknown) {
    return stringArray(value).join("\n");
  }

  function splitLines(value: string) {
    return value
      .split(/[\n,]/)
      .map((item) => item.trim())
      .filter(Boolean);
  }

  function isSafeIframeUrl(value: string) {
    try {
      const url = new URL(value.trim());
      return (
        url.protocol === "https:" &&
        Boolean(url.hostname) &&
        !url.username &&
        !url.password
      );
    } catch {
      return false;
    }
  }

  function isValidTimezone(value: string) {
    try {
      new Intl.DateTimeFormat("en", { timeZone: value }).format();
      return true;
    } catch {
      return false;
    }
  }

  function parseCalendarEvent(value: string) {
    const [date, ...title] = value.split("|");
    const normalizedDate = date?.trim();
    const normalizedTitle = title.join("|").trim();
    return /^\d{4}-\d{2}-\d{2}$/.test(normalizedDate) && normalizedTitle
      ? { date: normalizedDate, title: normalizedTitle }
      : null;
  }

  function calendarDateKey(date: Date) {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, "0");
    const day = String(date.getDate()).padStart(2, "0");
    return `${year}-${month}-${day}`;
  }

  function buildCalendarMonthDays(
    reference: Date,
    events: Array<{ date: string; title: string }>,
  ): CalendarMonthDay[] {
    const firstOfMonth = new Date(
      reference.getFullYear(),
      reference.getMonth(),
      1,
    );
    const firstCell = new Date(
      reference.getFullYear(),
      reference.getMonth(),
      1 - firstOfMonth.getDay(),
    );
    const todayKey = calendarDateKey(reference);

    return Array.from({ length: 42 }, (_, index) => {
      const date = new Date(
        firstCell.getFullYear(),
        firstCell.getMonth(),
        firstCell.getDate() + index,
      );
      const key = calendarDateKey(date);
      const eventCount = events.filter((event) => event.date === key).length;
      return {
        key,
        label: new Intl.DateTimeFormat("en", {
          weekday: "long",
          month: "long",
          day: "numeric",
          year: "numeric",
        }).format(date),
        dayNumber: date.getDate(),
        currentMonth: date.getMonth() === reference.getMonth(),
        today: key === todayKey,
        eventCount,
      };
    });
  }

  function formatRelative(value: string | number | undefined) {
    if (value === undefined || value === "") return "";
    const date =
      typeof value === "number" ? new Date(value * 1_000) : new Date(value);
    if (Number.isNaN(date.getTime())) return "";
    const minutes = Math.round((date.getTime() - now.getTime()) / 60_000);
    const formatter = new Intl.RelativeTimeFormat("en", { numeric: "auto" });
    if (Math.abs(minutes) < 60) return formatter.format(minutes, "minute");
    const hours = Math.round(minutes / 60);
    if (Math.abs(hours) < 24) return formatter.format(hours, "hour");
    return formatter.format(Math.round(hours / 24), "day");
  }

  function formatClock(timezone: string) {
    try {
      return new Intl.DateTimeFormat("en", {
        timeZone: timezone,
        hour: "2-digit",
        minute: "2-digit",
        hour12: false,
      }).format(now);
    } catch {
      return "Invalid zone";
    }
  }

  function openConfig() {
    const config = widget.config;
    draftTitle = typeof config.title === "string" ? config.title : "";
    listPrimary = "";
    listSecondary = "";
    textPrimary = "";
    textSecondary = "";
    selectValue = "";
    toggleValue = false;
    secretValue = "";
    clearSecret = false;
    rssSubscriptions = [];
    rssSubscriptionsError = "";
    rssSelectedSubscriptionIds = [];
    rssLimit = 24;
    rssDensity = "compact";
    youtubeGroups = [];
    youtubeSubscriptionCount = 0;
    youtubeOptionsError = "";
    youtubeScope = "";
    youtubeLimit = 10;
    youtubeDisplayStyle = "grid";
    formError = "";
    switch (widget.kind) {
      case "youtube":
        youtubeScope = String(config.youtube_scope ?? "");
        youtubeLimit = Math.min(40, Math.max(1, Number(config.limit) || 10));
        youtubeDisplayStyle =
          config.display_style === "table" ? "table" : "grid";
        void loadYoutubeOptions();
        break;
      case "rss":
        rssSelectedSubscriptionIds = stringArray(config.subscription_ids);
        rssLimit = Math.min(40, Math.max(1, Number(config.limit) || 24));
        rssDensity =
          config.density === "comfortable" ? "comfortable" : "compact";
        void loadRssSubscriptions(config);
        break;
      case "reddit":
        textPrimary = String(config.subreddit ?? "");
        textSecondary = String(config.client_id ?? "");
        selectValue = String(config.sort ?? "hot");
        break;
      case "stocks":
        listPrimary = lines(config.symbols);
        break;
      case "calendar":
        listPrimary = lines(config.events);
        break;
      case "clock":
        listPrimary = lines(config.timezones);
        break;
      case "iframe":
        textPrimary = String(config.url ?? "");
        break;
      case "html":
        textPrimary = String(config.source ?? "");
        break;
      case "releases":
        listPrimary = lines(config.repositories);
        break;
      case "streams":
        if (hasList(config.twitch_channels) || hasList(config.kick_channels)) {
          listPrimary = lines(config.twitch_channels);
          listSecondary = lines(config.kick_channels);
        } else if (config.platform === "kick") {
          listSecondary = lines(config.channels);
        } else {
          listPrimary = lines(config.channels);
        }
        textSecondary = String(config.client_id ?? "");
        break;
    }
    void fetchWidgetCapabilities()
      .then(
        (capabilities) =>
          (secretStorageEnabled = capabilities.secret_storage_enabled),
      )
      .catch(() => (secretStorageEnabled = false));
    configDialog?.showModal();
  }

  async function loadYoutubeOptions() {
    youtubeOptionsLoading = true;
    youtubeOptionsError = "";
    try {
      const reader = await fetchYoutubeReader();
      youtubeGroups = reader.groups;
      youtubeSubscriptionCount = reader.subscriptions.length;
    } catch (reason: unknown) {
      youtubeOptionsError =
        reason instanceof Error
          ? reason.message
          : "YouTube categories could not be loaded";
    } finally {
      youtubeOptionsLoading = false;
    }
  }

  async function loadRssSubscriptions(config: Record<string, unknown>) {
    rssSubscriptionsLoading = true;
    rssSubscriptionsError = "";
    try {
      const reader = await fetchRssReader();
      rssSubscriptions = reader.subscriptions;
      if (rssSelectedSubscriptionIds.length === 0) {
        const legacyUrls = stringArray(config.urls);
        rssSelectedSubscriptionIds = reader.subscriptions
          .filter((subscription) => legacyUrls.includes(subscription.url))
          .map((subscription) => subscription.id);
      } else {
        const available = new Set(reader.subscriptions.map((item) => item.id));
        rssSelectedSubscriptionIds = rssSelectedSubscriptionIds.filter((id) =>
          available.has(id),
        );
      }
    } catch (reason: unknown) {
      rssSubscriptionsError =
        reason instanceof Error
          ? reason.message
          : "RSS subscriptions could not be loaded";
    } finally {
      rssSubscriptionsLoading = false;
    }
  }

  function toggleRssSubscription(subscriptionId: string) {
    rssSelectedSubscriptionIds = rssSelectedSubscriptionIds.includes(
      subscriptionId,
    )
      ? rssSelectedSubscriptionIds.filter((id) => id !== subscriptionId)
      : [...rssSelectedSubscriptionIds, subscriptionId];
  }

  function buildKindConfig(): Record<string, unknown> {
    switch (widget.kind) {
      case "youtube":
        return {
          youtube_scope: youtubeScope,
          limit: Math.min(40, Math.max(1, Math.round(youtubeLimit || 10))),
          display_style: youtubeDisplayStyle,
        };
      case "rss":
        return {
          subscription_ids: rssSelectedSubscriptionIds,
          limit: rssLimit,
          density: rssDensity,
        };
      case "reddit":
        return {
          subreddit: textPrimary.trim(),
          sort: selectValue || "hot",
          client_id: textSecondary.trim(),
          limit: 20,
        };
      case "stocks":
        return {
          symbols: splitLines(listPrimary).map((symbol) =>
            symbol.toUpperCase(),
          ),
        };
      case "calendar":
        return { events: splitLines(listPrimary) };
      case "clock":
        return { timezones: splitLines(listPrimary).slice(0, 8) };
      case "iframe":
        return { url: textPrimary.trim() };
      case "html":
        return { source: textPrimary };
      case "releases":
        return { repositories: splitLines(listPrimary) };
      case "streams":
        return {
          twitch_channels: splitLines(listPrimary),
          kick_channels: splitLines(listSecondary),
          client_id: textSecondary.trim(),
        };
      default:
        return {};
    }
  }

  function buildConfig(): Record<string, unknown> {
    const config = buildKindConfig();
    if (draftTitle.trim()) config.title = draftTitle.trim();
    return config;
  }

  async function saveConfig(event: SubmitEvent) {
    event.preventDefault();
    if (saving) return;
    if (widget.kind === "clock") {
      const zones = splitLines(listPrimary);
      if (zones.length > 8) {
        formError = "A clock widget can track up to eight timezones.";
        return;
      }
      const invalid = zones.find((zone) => !isValidTimezone(zone));
      if (invalid) {
        formError = `${invalid} is not a valid IANA timezone.`;
        return;
      }
    }
    if (widget.kind === "rss" && rssSelectedSubscriptionIds.length === 0) {
      formError = "Choose at least one RSS subscription.";
      return;
    }
    if (widget.kind === "youtube" && !youtubeScope) {
      formError = "Choose All channels or one YouTube category.";
      return;
    }
    if (widget.kind === "iframe" && !isSafeIframeUrl(textPrimary)) {
      formError = "Enter an HTTPS URL without embedded credentials.";
      return;
    }
    if (
      widget.kind === "streams" &&
      splitLines(listPrimary).length + splitLines(listSecondary).length > 20
    ) {
      formError = "A stream tracker can follow up to 20 accounts.";
      return;
    }
    saving = true;
    formError = "";
    try {
      const updated = await updateDashboardWidgetConfig(widget.id, {
        config: buildConfig(),
        ...(secretValue.trim() ? { secret: secretValue.trim() } : {}),
        clear_secret: clearSecret,
      });
      onUpdate(updated);
      configDialog?.close();
      onToast("Widget configuration saved");
      if (remoteKinds.has(updated.kind)) await loadData(true);
    } catch (reason: unknown) {
      formError =
        reason instanceof Error
          ? reason.message
          : "Configuration was not saved";
    } finally {
      saving = false;
    }
  }

  /**
   * Loads provider data. Only the first load has nothing to show; a refresh keeps the
   * last good response on screen and reports a failure beside it rather than replacing
   * it with an error card.
   */
  async function loadData(refresh = false) {
    if (data) refreshing = true;
    else loading = true;
    loadError = "";
    try {
      data = await fetchWidgetData(widget.id, refresh);
    } catch (reason: unknown) {
      loadError =
        reason instanceof Error
          ? reason.message
          : "Provider data is unavailable";
    } finally {
      loading = false;
      refreshing = false;
    }
  }

  function openItem(item: WidgetDataItem) {
    return item.url && item.url !== "#" ? item.url : item.comments_url;
  }

  async function toggleRssSaved(item: WidgetDataItem) {
    if (!item.id || rssSavingItemId) return;
    const nextSaved = !item.saved_at;
    const previous = data;
    rssSavingItemId = item.id;
    if (data) {
      data = {
        ...data,
        items: data.items.map((candidate) =>
          candidate.id === item.id
            ? {
                ...candidate,
                saved_at: nextSaved ? new Date().toISOString() : null,
              }
            : candidate,
        ),
      };
    }
    try {
      const updated = await setRssItemSaved(item.id, nextSaved);
      if (data) {
        data = {
          ...data,
          items: data.items.map((candidate) =>
            candidate.id === updated.id
              ? { ...candidate, saved_at: updated.saved_at }
              : candidate,
          ),
        };
      }
    } catch (reason: unknown) {
      data = previous;
      loadError =
        reason instanceof Error
          ? reason.message
          : "Read Later could not be updated";
    } finally {
      rssSavingItemId = "";
    }
  }
</script>

<div class="integration-widget">
  <div class="integration-head">
    <h2 data-od-id={`integration-widget-title-${widget.id}`}>{displayName}</h2>
    {#if isRemote && isConfigured && widget.kind !== "rss"}
      <div class="integration-actions">
        <button
          class="ui-button ui-button--ghost ui-button--icon"
          type="button"
          disabled={loading || refreshing}
          onclick={() => loadData(true)}
          aria-label={`Refresh ${displayName}`}
          title={loading || refreshing
            ? "Refreshing…"
            : `Refresh ${displayName}`}
          data-od-id={`refresh-widget-${widget.id}`}
        >
          <RefreshCw
            class={loading || refreshing ? "spinning" : undefined}
            size={16}
            strokeWidth={1.8}
            aria-hidden="true"
          />
        </button>
      </div>
    {/if}
  </div>

  {#if loadError && data}
    <p class="integration-stale" role="status">
      Showing the last response · {loadError}
    </p>
  {/if}

  {#if data?.partial}
    <p class="integration-stale" role="status">
      Some accounts could not be refreshed. Available statuses are shown.
    </p>
  {/if}

  {#if widget.kind === "rss" && data}
    <p class="rss-widget-status" role="status">
      <span>
        Latest snapshot {data.refreshed_at
          ? formatRelative(data.refreshed_at)
          : "is waiting for its first refresh"}
      </span>
      <span>
        {data.source_count ?? 0}
        {(data.source_count ?? 0) === 1 ? "source" : "sources"}
        {#if data.stale_source_count}
          · {data.stale_source_count} need attention
        {:else if data.pending_source_count}
          · {data.pending_source_count} pending
        {/if}
      </span>
    </p>
  {/if}

  {#if !isConfigured}
    <div
      class="integration-empty"
      role="status"
      data-od-id={`widget-setup-${widget.id}`}
    >
      <strong>Not configured</strong>
      <span
        >Enter Edit layout, right-click this widget, and choose Edit widget.</span
      >
    </div>
  {:else if widget.kind === "clock"}
    <div class="clock-grid">
      {#each configuredTimezones.slice(0, widget.size === "compact" ? 3 : 8) as timezone (timezone)}
        <div class="clock-zone">
          <strong class="mono">{formatClock(timezone)}</strong>
          <span>{timezone.replaceAll("_", " ")}</span>
        </div>
      {/each}
    </div>
  {:else if widget.kind === "calendar"}
    <div class="calendar-layout">
      <div class="calendar-today">
        <span
          >{new Intl.DateTimeFormat("en", { month: "long" }).format(now)}</span
        >
        <strong class="mono">{now.getDate()}</strong>
        <small
          >{new Intl.DateTimeFormat("en", { weekday: "long" }).format(
            now,
          )}</small
        >
      </div>
      <div class="integration-list calendar-events">
        {#each calendarEvents.slice(0, widget.size === "compact" ? 2 : 6) as event (event.date + event.title)}
          <div class="integration-row">
            <span class="mono">{event.date.slice(5)}</span>
            <strong>{event.title}</strong>
          </div>
        {:else}
          <p class="integration-note">No personal events added.</p>
        {/each}
      </div>
      <section
        class="calendar-month"
        aria-label={`${calendarMonthLabel} calendar`}
        data-od-id={`calendar-month-${widget.id}`}
      >
        <header class="calendar-month-header">
          <strong>{calendarMonthLabel}</strong>
          <span>
            {calendarMonthEventCount}
            {calendarMonthEventCount === 1 ? "event" : "events"}
          </span>
        </header>
        <div
          class="calendar-month-grid"
          role="group"
          aria-label={`${calendarMonthLabel} dates`}
        >
          {#each calendarWeekdays as weekday (weekday)}
            <span class="calendar-month-weekday" aria-hidden="true"
              >{weekday}</span
            >
          {/each}
          {#each calendarMonthDays as day (day.key)}
            <button
              class={[
                "calendar-month-day",
                !day.currentMonth && "is-outside",
                day.today && "is-today",
                day.eventCount > 0 && "has-events",
              ]}
              type="button"
              onclick={() => onOpenCalendarDate(day.key)}
              aria-current={day.today ? "date" : undefined}
              aria-label={`${day.label}${day.eventCount ? `, ${day.eventCount} ${day.eventCount === 1 ? "event" : "events"}` : ""}`}
              data-od-id={`calendar-day-${widget.id}-${day.key}`}
            >
              <time datetime={day.key}>{day.dayNumber}</time>
              {#if day.eventCount > 0}
                <span class="calendar-event-marker" aria-hidden="true"></span>
              {/if}
            </button>
          {/each}
        </div>
      </section>
    </div>
  {:else if widget.kind === "iframe"}
    <iframe
      class="custom-frame"
      title="Custom dashboard frame"
      src={String(widget.config.url)}
      sandbox="allow-forms allow-popups allow-scripts"
      referrerpolicy="no-referrer"
    ></iframe>
  {:else if widget.kind === "html"}
    <iframe
      class="custom-frame"
      title="Custom HTML widget"
      srcdoc={htmlDocument}
      sandbox=""
      referrerpolicy="no-referrer"
    ></iframe>
  {:else if loading && !data}
    <div class="integration-loading" aria-live="polite">
      Loading provider data…
    </div>
  {:else if loadError && !data}
    <div class="integration-error" role="status">
      <strong>Could not load this source</strong>
      <span>{loadError}</span>
      <button
        class="ui-button ui-button--ghost text-button"
        type="button"
        onclick={() => loadData(true)}>Try again</button
      >
    </div>
  {:else if widget.kind === "bible-verse"}
    <figure class="bible-verse-card">
      <blockquote>{data?.items[0]?.title ?? "No verse available."}</blockquote>
      <figcaption>
        <strong>{data?.items[0]?.source ?? ""}</strong>
        <span>{data?.items[0]?.version ?? "English Revised Version"}</span>
      </figcaption>
    </figure>
  {:else if widget.kind !== "rss" && isDataBacked && data && visibleItems.length === 0}
    <div class="integration-zero" role="status">
      <strong>No matching items</strong>
      <span>The latest provider response did not contain anything to show.</span
      >
    </div>
  {:else if widget.kind === "youtube"}
    {#if widget.config.display_style === "table"}
      <div
        class="youtube-widget-table"
        data-od-id={`youtube-widget-table-${widget.id}`}
      >
        {#each visibleItems as item (item.id ?? item.url)}
          <!-- eslint-disable svelte/no-navigation-without-resolve -- stored YouTube destination -->
          <a
            class="youtube-widget-row"
            href={openItem(item)}
            target="_blank"
            rel="noreferrer"
          >
            {#if item.thumbnail}
              <img
                src={item.thumbnail}
                alt=""
                loading="lazy"
                referrerpolicy="no-referrer"
              />
            {/if}
            <span>
              <strong>{item.title}</strong>
              <small>{item.source} · {formatRelative(item.published_at)}</small>
            </span>
          </a>
          <!-- eslint-enable svelte/no-navigation-without-resolve -->
        {/each}
      </div>
    {:else}
      <div class="video-grid" data-od-id={`youtube-widget-grid-${widget.id}`}>
        {#each visibleItems as item (item.id ?? item.url)}
          <!-- eslint-disable svelte/no-navigation-without-resolve -- stored YouTube destination -->
          <a
            class="video-card"
            href={openItem(item)}
            target="_blank"
            rel="noreferrer"
          >
            {#if item.thumbnail}
              <img
                src={item.thumbnail}
                alt=""
                loading="lazy"
                referrerpolicy="no-referrer"
              />
            {/if}
            <span>
              <strong>{item.title}</strong>
              <small>{item.source} · {formatRelative(item.published_at)}</small>
            </span>
          </a>
          <!-- eslint-enable svelte/no-navigation-without-resolve -->
        {/each}
      </div>
    {/if}
  {:else if widget.kind === "rss"}
    <div
      class={[
        "rss-widget-list",
        widget.config.density === "comfortable" && "is-comfortable",
      ]}
    >
      {#each visibleItems as item (item.id ?? item.url ?? item.title)}
        <article class="rss-widget-row">
          {#if openItem(item)}
            <!-- eslint-disable-next-line svelte/no-navigation-without-resolve -- stored provider URL -->
            <a
              class="rss-widget-copy"
              href={openItem(item)}
              target="_blank"
              rel="noreferrer"
            >
              <strong>{item.title}</strong>
              <small>
                {item.source ?? "RSS"}{item.published_at
                  ? ` · ${formatRelative(item.published_at)}`
                  : ""}
              </small>
              {#if widget.config.density === "comfortable" && item.summary}
                <span>{item.summary}</span>
              {/if}
            </a>
          {:else}
            <div class="rss-widget-copy">
              <strong>{item.title}</strong>
              <small>{item.source ?? "RSS"}</small>
            </div>
          {/if}
          <div class="rss-widget-actions">
            {#if item.comments_url && item.comments_url !== item.url}
              <!-- eslint-disable-next-line svelte/no-navigation-without-resolve -- stored provider URL -->
              <a
                class="rss-widget-action"
                href={item.comments_url}
                target="_blank"
                rel="noreferrer"
                aria-label={`Open comments for ${item.title}`}
                title="Open comments"
              >
                <MessageCircle size={15} strokeWidth={1.8} aria-hidden="true" />
              </a>
            {/if}
            <button
              class={["rss-widget-action", item.saved_at && "is-active"]}
              type="button"
              disabled={rssSavingItemId !== ""}
              aria-label={item.saved_at
                ? `Remove ${item.title} from Read Later`
                : `Save ${item.title} to Read Later`}
              title={item.saved_at
                ? "Remove from Read Later"
                : "Save to Read Later"}
              onclick={() => toggleRssSaved(item)}
            >
              <Bookmark
                size={15}
                strokeWidth={1.8}
                fill={item.saved_at ? "currentColor" : "none"}
                aria-hidden="true"
              />
            </button>
          </div>
        </article>
      {:else}
        <p class="integration-note rss-widget-empty">
          No items are present in the latest cached snapshot.
        </p>
      {/each}
    </div>
  {:else if widget.kind === "stocks"}
    <div class="market-grid">
      {#each visibleItems as item (item.symbol)}
        <!-- eslint-disable svelte/no-navigation-without-resolve -- provider-supplied external URL -->
        <a
          class="market-quote"
          href={item.url}
          target="_blank"
          rel="noreferrer"
        >
          <span class="mono">{item.symbol}</span>
          <strong class="mono">{item.value?.toLocaleString() ?? "—"}</strong>
          <small class:item-positive={(item.change ?? 0) >= 0}>
            {item.change === undefined
              ? "No change data"
              : `${item.change >= 0 ? "+" : ""}${item.change.toFixed(2)}%`}
          </small>
        </a>
        <!-- eslint-enable svelte/no-navigation-without-resolve -->
      {/each}
    </div>
  {:else if widget.kind === "streams"}
    <div class="stream-grid">
      {#each visibleItems as item (item.url)}
        <!-- eslint-disable-next-line svelte/no-navigation-without-resolve -- provider-supplied external URL -->
        <a class="stream-row" href={item.url} target="_blank" rel="noreferrer">
          <span class:item-live={item.live} class="stream-state"
            >{item.live ? "Live" : "Offline"}</span
          >
          <span>
            <strong>{item.title}</strong>
            <small>
              {item.provider ? `${item.provider} · ` : ""}{item.category ??
                "No current category"}
            </small>
          </span>
          <span class="mono">{item.viewers?.toLocaleString() ?? ""}</span>
        </a>
      {/each}
    </div>
  {:else}
    <div class="integration-list">
      {#each visibleItems as item (item.url ?? item.title)}
        <!-- eslint-disable svelte/no-navigation-without-resolve -- provider-supplied external URL -->
        <a
          class="integration-row"
          href={openItem(item)}
          target="_blank"
          rel="noreferrer"
        >
          <span>
            <strong>{item.title}</strong>
            <small>
              {item.version ??
                item.source ??
                item.provider ??
                formatRelative(item.published_at)}
            </small>
          </span>
          {#if widget.kind === "reddit"}
            <span class="mono row-stat">{item.score ?? 0} ↑</span>
          {:else}
            <span aria-hidden="true">↗</span>
          {/if}
        </a>
        <!-- eslint-enable svelte/no-navigation-without-resolve -->
      {/each}
    </div>
  {/if}
</div>

<dialog
  class="settings-dialog integration-dialog"
  {@attach captureConfigDialog}
  onclick={(event) => event.target === configDialog && configDialog.close()}
  data-od-id={`configure-widget-${widget.id}`}
>
  <div class="settings-heading">
    <div>
      <h2>Configure {displayName}</h2>
      <p>Settings apply only to this widget.</p>
    </div>
    <button
      class="ui-button ui-button--ghost ui-button--icon dialog-close"
      type="button"
      aria-label="Close widget configuration"
      onclick={() => configDialog?.close()}
      ><X size={18} strokeWidth={1.8} aria-hidden="true" /></button
    >
  </div>
  <form class="settings-form integration-form" onsubmit={saveConfig}>
    <div class="settings-form-scroll integration-form-fields">
      <label for={`integration-title-${widget.id}`}>Widget name</label>
      <input
        id={`integration-title-${widget.id}`}
        bind:value={draftTitle}
        maxlength="80"
        placeholder={widgetNames[widget.kind] ?? "Widget"}
      />
      <p class="field-note">Shown in edit mode and the widget action menu.</p>

      {#if widget.kind === "youtube"}
        <label for={`youtube-scope-${widget.id}`}>Uploads source</label>
        {#if youtubeOptionsLoading}
          <p class="rss-widget-source-state" role="status">
            Loading YouTube categories…
          </p>
        {:else if youtubeOptionsError}
          <p class="form-error" role="alert">{youtubeOptionsError}</p>
        {:else if youtubeSubscriptionCount === 0}
          <p class="rss-widget-source-state">
            Follow channels from the YouTube page before configuring this
            widget.
          </p>
        {:else}
          <select id={`youtube-scope-${widget.id}`} bind:value={youtubeScope}>
            <option value="">Choose a source…</option>
            <option value="all">All channels</option>
            {#if youtubeGroups.length > 0}
              <optgroup label="Categories">
                {#each youtubeGroups as group (group.id)}
                  <option value={group.id}>{group.name}</option>
                {/each}
              </optgroup>
            {/if}
          </select>
        {/if}
        <p class="field-note">
          Uses the subscriptions and categories already managed in YouTube.
        </p>
        <div class="youtube-widget-display-settings">
          <label for={`youtube-limit-${widget.id}`}>
            <span>Number of videos</span>
            <input
              id={`youtube-limit-${widget.id}`}
              type="number"
              min="1"
              max="40"
              step="1"
              bind:value={youtubeLimit}
            />
          </label>
          <label for={`youtube-style-${widget.id}`}>
            <span>Display style</span>
            <select
              id={`youtube-style-${widget.id}`}
              bind:value={youtubeDisplayStyle}
            >
              <option value="grid">Grid</option>
              <option value="table">Table</option>
            </select>
          </label>
        </div>
      {:else if widget.kind === "rss"}
        <div class="rss-widget-source-heading">
          <div>
            <span class="rss-widget-source-label">Subscriptions</span>
            <p class="field-note">
              The dashboard reads the latest background-cached snapshot. It
              never fetches feeds on demand.
            </p>
          </div>
          {#if rssSubscriptions.length > 0}
            <button
              class="ui-button ui-button--ghost text-button"
              type="button"
              onclick={() =>
                (rssSelectedSubscriptionIds =
                  rssSelectedSubscriptionIds.length === rssSubscriptions.length
                    ? []
                    : rssSubscriptions.map((item) => item.id))}
            >
              {rssSelectedSubscriptionIds.length === rssSubscriptions.length
                ? "Clear all"
                : "Select all"}
            </button>
          {/if}
        </div>
        {#if rssSubscriptionsLoading}
          <p class="rss-widget-source-state" role="status">
            Loading subscriptions…
          </p>
        {:else if rssSubscriptionsError}
          <p class="form-error" role="alert">{rssSubscriptionsError}</p>
        {:else if rssSubscriptions.length === 0}
          <p class="rss-widget-source-state">
            Add a feed from the RSS page before configuring this widget.
          </p>
        {:else}
          <div
            class="rss-widget-source-picker"
            data-od-id={`rss-widget-sources-${widget.id}`}
          >
            {#each rssSubscriptions as subscription (subscription.id)}
              <button
                class="ui-toggle-button rss-widget-source-option"
                type="button"
                aria-pressed={rssSelectedSubscriptionIds.includes(
                  subscription.id,
                )}
                onclick={() => toggleRssSubscription(subscription.id)}
              >
                <span class="ui-toggle-indicator" aria-hidden="true"></span>
                <span>
                  <strong
                    >{subscription.custom_name || subscription.title}</strong
                  >
                  <small>{subscription.category}</small>
                </span>
              </button>
            {/each}
          </div>
        {/if}
        <div class="rss-widget-display-settings">
          <label for={`rss-limit-${widget.id}`}>
            <span>Cached item limit</span>
            <input
              id={`rss-limit-${widget.id}`}
              type="number"
              min="1"
              max="40"
              bind:value={rssLimit}
            />
          </label>
          <label for={`rss-density-${widget.id}`}>
            <span>Row density</span>
            <select id={`rss-density-${widget.id}`} bind:value={rssDensity}>
              <option value="compact">Compact</option>
              <option value="comfortable">Comfortable</option>
            </select>
          </label>
        </div>
      {:else if widget.kind === "reddit"}
        <label for={`subreddit-${widget.id}`}>Subreddit</label>
        <input
          id={`subreddit-${widget.id}`}
          bind:value={textPrimary}
          placeholder="selfhosted"
        />
        <label for={`reddit-sort-${widget.id}`}>Sort</label>
        <select id={`reddit-sort-${widget.id}`} bind:value={selectValue}>
          <option value="hot">Hot</option>
          <option value="new">New</option>
          <option value="top">Top</option>
          <option value="rising">Rising</option>
        </select>
        <label for={`reddit-client-${widget.id}`}
          >Reddit app client ID (optional)</label
        >
        <input id={`reddit-client-${widget.id}`} bind:value={textSecondary} />
      {:else if widget.kind === "stocks"}
        <label for={`symbols-${widget.id}`}>Market symbols</label>
        <textarea
          id={`symbols-${widget.id}`}
          bind:value={listPrimary}
          rows="5"
          placeholder="SPY&#10;BTC-USD&#10;AAPL"></textarea>
      {:else if widget.kind === "calendar"}
        <label for={`events-${widget.id}`}>Personal events</label>
        <textarea
          id={`events-${widget.id}`}
          bind:value={listPrimary}
          rows="7"
          placeholder="2026-08-21 | Project review"></textarea>
        <p class="field-note">One event per line using YYYY-MM-DD | Title.</p>
      {:else if widget.kind === "clock"}
        <label for={`zones-${widget.id}`}>IANA timezones</label>
        <textarea
          id={`zones-${widget.id}`}
          bind:value={listPrimary}
          rows="5"
          placeholder="America/New_York&#10;Europe/London"></textarea>
        <p class="field-note">
          One per line, up to eight. Each clock widget keeps its own list.
        </p>
      {:else if widget.kind === "iframe"}
        <label for={`frame-${widget.id}`}>HTTPS source URL</label>
        <input
          id={`frame-${widget.id}`}
          type="url"
          bind:value={textPrimary}
          placeholder="https://example.com/embed"
        />
        <p class="field-note">
          Embedded without same-origin access. The destination may still block
          framing.
        </p>
      {:else if widget.kind === "html"}
        <label for={`html-${widget.id}`}>HTML source</label>
        <textarea
          class="integration-code-editor"
          id={`html-${widget.id}`}
          bind:value={textPrimary}
          rows="10"
          placeholder="<p>Private dashboard note</p>"></textarea>
        <p class="field-note">
          Rendered in an isolated sandbox. Scripts, navigation, and parent-page
          access are disabled.
        </p>
      {:else if widget.kind === "releases"}
        <label for={`repos-${widget.id}`}>Repositories</label>
        <textarea
          id={`repos-${widget.id}`}
          bind:value={listPrimary}
          rows="7"
          placeholder="github:glanceapp/glance&#10;gitlab:owner/project&#10;codeberg:forgejo/forgejo&#10;gitea@git.example.com:owner/project"
        ></textarea>
        <p class="field-note">
          Supports GitHub, GitLab, Codeberg, and public HTTPS Gitea or Forgejo
          instances.
        </p>
      {:else if widget.kind === "streams"}
        <label for={`twitch-channels-${widget.id}`}>Twitch accounts</label>
        <textarea
          id={`twitch-channels-${widget.id}`}
          bind:value={listPrimary}
          rows="5"
          placeholder="account-name"
          data-od-id={`stream-tracker-twitch-${widget.id}`}></textarea>
        <label for={`kick-channels-${widget.id}`}>Kick accounts</label>
        <textarea
          id={`kick-channels-${widget.id}`}
          bind:value={listSecondary}
          rows="5"
          placeholder="account-name"
          data-od-id={`stream-tracker-kick-${widget.id}`}></textarea>
        <p class="field-note">
          One account per line, up to 20 accounts across both platforms.
        </p>
        <label for={`twitch-client-${widget.id}`}>Twitch client ID</label>
        <input
          id={`twitch-client-${widget.id}`}
          bind:value={textSecondary}
          data-od-id={`stream-tracker-client-id-${widget.id}`}
        />
      {/if}

      {#if widget.kind === "reddit" || widget.kind === "releases" || widget.kind === "streams"}
        <label for={`secret-${widget.id}`}>
          {widget.kind === "reddit"
            ? "Reddit app secret"
            : widget.kind === "streams"
              ? "Twitch client secret"
              : "Provider API token (optional)"}
        </label>
        <input
          id={`secret-${widget.id}`}
          type="password"
          bind:value={secretValue}
          disabled={!secretStorageEnabled}
          autocomplete="new-password"
          placeholder={widget.has_secret ? "Stored — enter to replace" : ""}
        />
        {#if !secretStorageEnabled}
          <p class="field-note">
            Set PANDAN_SECRET_KEY on the server to enable encrypted credential
            storage.
          </p>
        {:else if widget.has_secret}
          <button
            class="ui-toggle-button switch-row"
            type="button"
            aria-pressed={clearSecret}
            onclick={() => (clearSecret = !clearSecret)}
          >
            <span class="ui-toggle-indicator" aria-hidden="true"
              >{#if clearSecret}<Check size={13} />{/if}</span
            >
            <span>Remove the stored credential</span>
          </button>
        {/if}
      {/if}

      {#if formError}<p class="form-error" role="alert">{formError}</p>{/if}
    </div>
    <div class="settings-actions">
      <button
        class="ui-button ui-button--secondary secondary-btn"
        type="button"
        onclick={() => configDialog?.close()}>Cancel</button
      >
      <button
        class="ui-button ui-button--primary primary-btn"
        type="submit"
        disabled={saving}>{saving ? "Saving…" : "Save configuration"}</button
      >
    </div>
  </form>
</dialog>
