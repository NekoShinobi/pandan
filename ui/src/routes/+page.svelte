<script lang="ts">
  import { GridStack, type GridItemHTMLElement } from "gridstack";
  import "gridstack/dist/gridstack.min.css";
  import ArrowRight from "lucide-svelte/icons/arrow-right";
  import ArchiveIcon from "lucide-svelte/icons/archive";
  import BookmarkIcon from "lucide-svelte/icons/bookmark";
  import BookOpen from "lucide-svelte/icons/book-open";
  import CalendarDays from "lucide-svelte/icons/calendar-days";
  import ChartCandlestick from "lucide-svelte/icons/chart-candlestick";
  import Check from "lucide-svelte/icons/check";
  import CheckSquare2 from "lucide-svelte/icons/square-check-big";
  import ChevronDown from "lucide-svelte/icons/chevron-down";
  import Code2 from "lucide-svelte/icons/code-xml";
  import Columns3 from "lucide-svelte/icons/columns-3";
  import ContactRound from "lucide-svelte/icons/contact-round";
  import Copy from "lucide-svelte/icons/copy";
  import Ellipsis from "lucide-svelte/icons/ellipsis";
  import DownloadIcon from "lucide-svelte/icons/download";
  import ExternalLink from "lucide-svelte/icons/external-link";
  import Home from "lucide-svelte/icons/house";
  import Info from "lucide-svelte/icons/info";
  import Menu from "lucide-svelte/icons/menu";
  import Megaphone from "lucide-svelte/icons/megaphone";
  import MessageSquareText from "lucide-svelte/icons/message-square-text";
  import Music2 from "lucide-svelte/icons/music-2";
  import Paperclip from "lucide-svelte/icons/paperclip";
  import Pause from "lucide-svelte/icons/pause";
  import Pencil from "lucide-svelte/icons/pencil";
  import Play from "lucide-svelte/icons/play";
  import Plus from "lucide-svelte/icons/plus";
  import Repeat2 from "lucide-svelte/icons/repeat-2";
  import RotateCcw from "lucide-svelte/icons/rotate-ccw";
  import ReceiptText from "lucide-svelte/icons/receipt-text";
  import Podcast from "lucide-svelte/icons/podcast";
  import RotateCw from "lucide-svelte/icons/rotate-cw";
  import Rss from "lucide-svelte/icons/rss";
  import Search from "lucide-svelte/icons/search";
  import Settings from "lucide-svelte/icons/settings";
  import SkipBack from "lucide-svelte/icons/skip-back";
  import SkipForward from "lucide-svelte/icons/skip-forward";
  import SlidersHorizontal from "lucide-svelte/icons/sliders-horizontal";
  import Star from "lucide-svelte/icons/star";
  import Tag from "lucide-svelte/icons/tag";
  import Trash2 from "lucide-svelte/icons/trash-2";
  import Volume1 from "lucide-svelte/icons/volume-1";
  import Volume2 from "lucide-svelte/icons/volume-2";
  import VolumeOff from "lucide-svelte/icons/volume-off";
  import Wallpaper from "lucide-svelte/icons/wallpaper";
  import X from "lucide-svelte/icons/x";
  import Youtube from "lucide-svelte/icons/circle-play";
  import { onDestroy, onMount, tick } from "svelte";
  import { createViewSwap } from "#lib/viewSwap.svelte.js";
  import { motionDisclosure, motionPopover } from "#lib/motion.svelte.js";
  import {
    PAYMENT_CALENDAR_COLOR,
    paymentDateKeysBetween,
  } from "#lib/paymentSchedule.js";
  import { MediaQuery, SvelteMap, SvelteSet } from "svelte/reactivity";
  import AnimatedList from "#lib/components/AnimatedList.svelte";
  import PandanColorPicker from "#lib/components/PandanColorPicker.svelte";
  import PandanDatePicker from "#lib/components/PandanDatePicker.svelte";
  import AudioVisualization from "#lib/AudioVisualization.svelte";
  import AudioVisualizationControl from "#lib/AudioVisualizationControl.svelte";
  import BackgroundSettings from "#lib/BackgroundSettings.svelte";
  import BrandingSettings from "#lib/BrandingSettings.svelte";
  import PrismaticBurst from "#lib/components/PrismaticBurst.svelte";
  import DashboardWidgetCard from "#lib/DashboardWidgetCard.svelte";
  import DashboardWidgetSettingsDialog from "#lib/DashboardWidgetSettingsDialog.svelte";
  import EmbeddedPage from "#lib/EmbeddedPage.svelte";
  import EmbeddedPageIcon from "#lib/EmbeddedPageIcon.svelte";
  import JellyfinSettings from "#lib/JellyfinSettings.svelte";
  import LazyPage from "#lib/LazyPage.svelte";
  import NtfyPopover from "#lib/NtfyPopover.svelte";
  import NtfyPriority from "#lib/NtfyPriority.svelte";
  import NetworkAccessSettings from "#lib/NetworkAccessSettings.svelte";
  import OllamaSettings from "#lib/OllamaSettings.svelte";
  import PwaInstallSettings from "#lib/PwaInstallSettings.svelte";
  import SidebarUtilities from "#lib/SidebarUtilities.svelte";
  import TypedHeading from "#lib/TypedHeading.svelte";
  import {
    MAX_PLAYBACK_VOLUME,
    SKIP_BACK_SECONDS,
    SKIP_FORWARD_SECONDS,
    formatPlaybackTime,
    podcastPlayer,
  } from "#lib/podcastPlayer.svelte.js";
  import {
    applyDashboardTemplate,
    archiveTask,
    brandAssetUrl,
    bookmarkFaviconUrl,
    clearCompletedTasks,
    cloneTask,
    createAdministrator,
    createBookmark,
    createDashboardWidget,
    createTask,
    deleteAvatar,
    deleteBookmark,
    deleteDashboardWidget,
    deleteManagedUser,
    deleteTask,
    deleteTaskAttachment,
    deleteUserContent,
    fetchAuthenticationSettings,
    fetchArchivedTasks,
    fetchBrowserSessions,
    fetchCalendar,
    fetchDashboard,
    fetchTaskCompletions,
    fetchPaymentSubscriptions,
    fetchManagedUsers,
    forceSignOutSession,
    loginAccount,
    logoutAccount,
    registerAccount,
    restoreTask,
    setTaskCompleted,
    taskAttachmentUrl,
    updateTask,
    updateAuthenticationSettings,
    updateAvatar,
    updateDashboardWidgetLayout,
    updateHighlightColor,
    updateManagedUserRole,
    updateUserSettings,
    uploadTaskAttachment,
    type AuthenticationConfig,
    type Bookmark,
    type BrowserSession,
    type CalendarEvent,
    type CalendarResponse,
    type DashboardTemplateId,
    type DashboardWidget,
    type EmbeddedPage as EmbeddedPageRecord,
    type EmbeddedPagesResponse,
    type InstanceBranding,
    type ManagedUser,
    type LoginAppearance,
    type KanbanSection,
    type NtfyNotification,
    type PaymentSubscription,
    type Task,
    type TaskAttachment,
    type TaskCompletion,
    type TaskInput,
    type UserSettings,
    type UserContentScope,
    type UserAppearance,
    type WallpaperSlot,
    type WallSlot,
    type WidgetKind,
    type WidgetSize,
  } from "#lib/api.js";
  import type { ColorPreset, HexColor } from "#lib/color.js";
  import type { PageData } from "./$types";

  type AuthMode = "login" | "register";
  type ProductPage =
    | "announcements"
    | "dashboard"
    | "bookmarks"
    | "tasks"
    | "kanban"
    | "contacts"
    | "calendar"
    | "rss"
    | "journal"
    | "lines"
    | "walls"
    | "youtube"
    | "downloads"
    | "podcasts"
    | "music"
    | "coding"
    | "subscriptions"
    | "trading"
    | "notifications"
    | "settings";
  type ActivePage =
    { kind: "builtin"; id: ProductPage } | { kind: "embedded"; id: string };
  type CommandGroup = "PAGES" | "ACTIONS" | "WEB";
  type CommandItem = {
    id: string;
    group: CommandGroup;
    label: string;
    hint: string;
    keywords: string;
    run: () => void;
  };
  type TaskView = "active" | "archived";
  type SettingsCategory =
    | "preferences"
    | "custom-pages"
    | "user-settings"
    | "sessions"
    | "data-management"
    | "instance-settings"
    | "network-settings"
    | "logs"
    | "user-management";
  type SettingsGroup = {
    label: "General" | "Security" | "Administration";
    administratorOnly: boolean;
    items: Array<{
      id: SettingsCategory;
      label: string;
      description: string;
    }>;
  };
  type TaskDueGroup = {
    id: "overdue" | "today" | "this-week" | "this-month" | "future" | "never";
    label: string;
    range: string;
    tasks: Task[];
  };
  type DashboardCalendarDay = {
    key: string;
    day: number;
    currentMonth: boolean;
    today: boolean;
  };
  type DashboardCalendarEventSummary = {
    count: number;
    colors: string[];
  };

  const defaultHighlightColor = "#72D577" as HexColor;
  const highlightColorPresets: readonly ColorPreset[] = [
    { value: defaultHighlightColor, label: "Pandan green" },
    { value: "#35B9D0", label: "Signal cyan" },
    { value: "#5F91F2", label: "Terminal blue" },
    { value: "#A985F5", label: "Violet" },
    { value: "#E36F9A", label: "Rose" },
    { value: "#E69A45", label: "Amber" },
  ];

  function mixHexColor(
    base: HexColor,
    target: HexColor,
    targetWeight: number,
  ): HexColor {
    const channel = (source: HexColor, offset: number) =>
      Number.parseInt(source.slice(offset, offset + 2), 16);
    const mixed = [1, 3, 5]
      .map((offset) =>
        Math.round(
          channel(base, offset) * (1 - targetWeight) +
            channel(target, offset) * targetWeight,
        )
          .toString(16)
          .padStart(2, "0"),
      )
      .join("");
    return `#${mixed}` as HexColor;
  }

  function deriveFocusBurstColors(base: HexColor): string[] {
    return [
      mixHexColor(base, "#050706", 0.94),
      base,
      mixHexColor(base, "#FFFFFF", 0.48),
      "#395fff",
      "#c87dff",
    ];
  }

  const settingsGroups: SettingsGroup[] = [
    {
      label: "General",
      administratorOnly: false,
      items: [
        {
          id: "preferences",
          label: "Preferences",
          description:
            "Regional defaults, reading behavior, and your Main background.",
        },
        {
          id: "custom-pages",
          label: "Custom Pages",
          description: "Personal links and administrator-managed global pages.",
        },
      ],
    },
    {
      label: "Security",
      administratorOnly: false,
      items: [
        {
          id: "user-settings",
          label: "User Settings",
          description:
            "Profile identity and the sign-in method for this account.",
        },
        {
          id: "sessions",
          label: "Sessions",
          description:
            "Review active browsers and force a session to sign out.",
        },
        {
          id: "data-management",
          label: "Data Management",
          description: "Permanently clear one account-owned content area.",
        },
      ],
    },
    {
      label: "Administration",
      administratorOnly: true,
      items: [
        {
          id: "instance-settings",
          label: "Instance Settings",
          description: "Account access policy and the public Login background.",
        },
        {
          id: "network-settings",
          label: "Network Settings",
          description: "Exact server destinations allowed for managed fetches.",
        },
        {
          id: "logs",
          label: "Logs",
          description:
            "Persistent diagnostics, rotation, retention, and recent events.",
        },
        {
          id: "user-management",
          label: "User Management",
          description: "Roles, account activity, and account removal.",
        },
      ],
    },
  ];

  const destructiveContentActions: Array<{
    scope: UserContentScope;
    title: string;
    description: string;
  }> = [
    {
      scope: "contacts",
      title: "All Contacts",
      description: "Contacts, Profile Pictures, And CardDAV Sources.",
    },
    {
      scope: "tasks",
      title: "All Tasks",
      description:
        "Active And Archived Tasks, Subtasks, Labels, And Attachments.",
    },
    {
      scope: "calendar",
      title: "All Calendars",
      description: "Calendar Subscriptions And Their Cached Events.",
    },
    {
      scope: "rss",
      title: "All RSS Feeds",
      description: "Feed Subscriptions, Articles, Categories, And Read State.",
    },
    {
      scope: "journal",
      title: "All Journal Entries",
      description: "Every Journal Document And Nested Entry.",
    },
    {
      scope: "lines",
      title: "All Lines Posts",
      description:
        "Your Public And Private Posts, Replies, Reactions, And Attachments.",
    },
    {
      scope: "youtube",
      title: "All YouTube Data",
      description: "Your Channel Subscriptions, Groups, And Display Settings.",
    },
    {
      scope: "downloads",
      title: "All Downloads",
      description:
        "Queued Jobs, Download History, And Every Stored Media File.",
    },
    {
      scope: "podcasts",
      title: "All Podcast Data",
      description:
        "Your Subscriptions, Play Queue, Saved Episodes, Progress, And Requests.",
    },
    {
      scope: "coding",
      title: "All Coding Projects",
      description: "Tracked Repositories And Saved Provider Credentials.",
    },
    {
      scope: "subscriptions",
      title: "All Paid Subscriptions",
      description: "Every Recurring Service And Its Cost History.",
    },
  ];

  let { data }: { data: PageData } = $props();

  type WidgetCatalogGroup =
    "Layout" | "Planning" | "Information" | "Media" | "Integrations" | "Custom";
  type WidgetMode = { size: WidgetSize; label: string };
  type WidgetCatalogItem = {
    kind: WidgetKind;
    title: string;
    description: string;
    defaultMode: WidgetSize;
    modes: WidgetMode[];
    group: WidgetCatalogGroup;
    singleInstance?: boolean;
  };
  type DashboardTemplateDefinition = {
    id: DashboardTemplateId;
    title: string;
    description: string;
    widgetCount: number;
    previewRows: number[][];
  };

  const dashboardTemplates: DashboardTemplateDefinition[] = [
    {
      id: "daily-overview",
      title: "Daily overview",
      description:
        "A balanced home for today’s work, timezones, bookmarks, calendar, and weather.",
      widgetCount: 8,
      previewRows: [[12], [4, 4, 4], [8, 4], [4, 8]],
    },
    {
      id: "focus-planner",
      title: "Focus planner",
      description:
        "A planning-first canvas with a large task list and a compact utility row.",
      widgetCount: 8,
      previewRows: [[12], [12], [6, 6], [12], [4, 4, 4]],
    },
    {
      id: "signal-desk",
      title: "Signal desk",
      description:
        "Feeds, channels, markets, releases, live streams, weather, and local time.",
      widgetCount: 10,
      previewRows: [[12], [12], [6, 6], [6, 6], [6, 6], [8, 4]],
    },
    {
      id: "media-studio",
      title: "Media studio",
      description:
        "A visual canvas for an image, music visualizer, reading, links, and embeds.",
      widgetCount: 8,
      previewRows: [[12], [6, 6], [12], [8, 4], [6, 6]],
    },
  ];

  const widgetCatalog: WidgetCatalogItem[] = [
    {
      kind: "welcome",
      title: "Welcome",
      description:
        "A compact session greeting with an optional dashboard status line.",
      defaultMode: "full",
      modes: [{ size: "full", label: "Banner" }],
      group: "Layout",
      singleInstance: true,
    },
    {
      kind: "section-header",
      title: "Category header",
      description: "Name a group of widgets without adding another panel.",
      defaultMode: "full",
      modes: [{ size: "full", label: "Header" }],
      group: "Layout",
    },
    {
      kind: "divider",
      title: "Line divider",
      description:
        "Add a solid, dashed, or dotted horizontal rule between widget groups.",
      defaultMode: "full",
      modes: [{ size: "full", label: "Rule" }],
      group: "Layout",
    },
    {
      kind: "task-summary",
      title: "Today",
      description:
        "Tasks due today with either a completion-only or agenda display.",
      defaultMode: "compact",
      modes: [
        { size: "compact", label: "Summary" },
        { size: "standard", label: "Agenda" },
      ],
      group: "Planning",
    },
    {
      kind: "image-frame",
      title: "Image frame",
      description:
        "Display an account-private image with optional caption and crop controls.",
      defaultMode: "standard",
      modes: [{ size: "standard", label: "Image frame" }],
      group: "Media",
    },
    {
      kind: "music-visualizer",
      title: "Music visualizer",
      description:
        "Render the shared audio analysis inside the dashboard with transparent, panel, artwork, or custom-image backgrounds.",
      defaultMode: "standard",
      modes: [{ size: "standard", label: "Visualizer" }],
      group: "Media",
    },
    {
      kind: "focus",
      title: "Next focus",
      description: "Set a goal and launch a timer with your preferred default.",
      defaultMode: "standard",
      modes: [{ size: "standard", label: "Timer" }],
      group: "Planning",
    },
    {
      kind: "task-list",
      title: "Task list",
      description:
        "Create, complete, and clear personal tasks, with optional priority labels.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "Short list" },
        { size: "standard", label: "Working list" },
        { size: "wide", label: "Full list" },
      ],
      group: "Planning",
    },
    {
      kind: "calendar-overview",
      title: "Calendar overview",
      description:
        "Tasks, birthdays, subscriptions, and payments by month, with optional markers.",
      defaultMode: "compact",
      modes: [{ size: "compact", label: "Month" }],
      group: "Planning",
      singleInstance: true,
    },
    {
      kind: "local-time",
      title: "Local time",
      description:
        "Every saved Sidebar Monitor timezone in analog or digital form.",
      defaultMode: "compact",
      modes: [{ size: "compact", label: "Clock list" }],
      group: "Information",
      singleInstance: true,
    },
    {
      kind: "bookmarks",
      title: "Bookmarks",
      description:
        "Your account-scoped quick links with stored favicons and optional hostnames.",
      defaultMode: "compact",
      modes: [{ size: "compact", label: "Quick links" }],
      group: "Information",
      singleInstance: true,
    },
    {
      kind: "weather",
      title: "Weather",
      description:
        "Local conditions with city, unit, and hourly-forecast controls.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "Current" },
        { size: "standard", label: "Short forecast" },
        { size: "wide", label: "Extended forecast" },
      ],
      group: "Information",
    },
    {
      kind: "bible-verse",
      title: "Bible Verse",
      description: "A new passage from the English Revised Version each day.",
      defaultMode: "standard",
      modes: [{ size: "standard", label: "Daily passage" }],
      group: "Information",
    },
    {
      kind: "youtube",
      title: "YouTube uploads",
      description:
        "Recent uploads from all subscribed channels or one existing YouTube category.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "Single column" },
        { size: "standard", label: "Balanced" },
        { size: "wide", label: "Gallery" },
      ],
      group: "Integrations",
    },
    {
      kind: "rss",
      title: "RSS feeds",
      description: "Combine RSS and Atom sources into one reading list.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "3 articles" },
        { size: "standard", label: "5 articles" },
        { size: "wide", label: "10 articles" },
      ],
      group: "Integrations",
    },
    {
      kind: "reddit",
      title: "Reddit",
      description: "Follow a subreddit with optional app authentication.",
      defaultMode: "standard",
      modes: [
        { size: "compact", label: "3 posts" },
        { size: "standard", label: "5 posts" },
        { size: "wide", label: "10 posts" },
      ],
      group: "Integrations",
    },
    {
      kind: "stocks",
      title: "Stock tickers",
      description: "Track equities, funds, and crypto market symbols.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "3 tickers" },
        { size: "standard", label: "5 tickers" },
        { size: "wide", label: "10 tickers" },
      ],
      group: "Integrations",
    },
    {
      kind: "releases",
      title: "Code releases",
      description: "GitHub, GitLab, Codeberg, Gitea, and Forgejo releases.",
      defaultMode: "wide",
      modes: [
        { size: "compact", label: "3 releases" },
        { size: "standard", label: "5 releases" },
        { size: "wide", label: "10 releases" },
      ],
      group: "Integrations",
    },
    {
      kind: "streams",
      title: "Live channels",
      description: "Follow up to 20 Twitch and Kick accounts.",
      defaultMode: "standard",
      modes: [
        { size: "compact", label: "3 channels" },
        { size: "standard", label: "5 channels" },
        { size: "wide", label: "10 channels" },
      ],
      group: "Integrations",
    },
    {
      kind: "iframe",
      title: "Custom iframe",
      description: "Embed a sandboxed HTTPS dashboard surface.",
      defaultMode: "full",
      modes: [{ size: "full", label: "Embedded page" }],
      group: "Custom",
    },
    {
      kind: "html",
      title: "Custom HTML",
      description: "Render static HTML inside an isolated sandbox.",
      defaultMode: "standard",
      modes: [{ size: "standard", label: "HTML panel" }],
      group: "Custom",
    },
  ];
  const widgetCatalogGroups = [
    "Layout",
    "Planning",
    "Information",
    "Media",
    "Integrations",
    "Custom",
  ] as const;
  const retiredDashboardWidgetKinds = new Set<WidgetKind>([
    "feed-list",
    "feed-sources",
  ]);
  const widgetMinimumRows: Partial<Record<WidgetKind, number>> = {
    welcome: 2,
    "local-time": 3,
    "calendar-overview": 5,
    bookmarks: 3,
    "section-header": 1,
    divider: 1,
    "image-frame": 3,
    "music-visualizer": 3,
    weather: 4,
    "task-summary": 3,
    focus: 3,
    "task-list": 4,
    youtube: 3,
    rss: 3,
    reddit: 3,
    stocks: 3,
    calendar: 4,
    clock: 3,
    iframe: 3,
    html: 3,
    releases: 3,
    streams: 3,
    "bible-verse": 3,
  };

  const clockMarks = Array.from({ length: 12 }, (_, index) => index);
  const dashboardCalendarWeekdayLabels = {
    sunday: ["S", "M", "T", "W", "T", "F", "S"],
    monday: ["M", "T", "W", "T", "F", "S", "S"],
  } as const;
  const focusDurations = [15, 25, 45] as const;
  const kanbanSubmenuItems: Array<{
    id: KanbanSection;
    label: string;
    description: string;
  }> = [
    {
      id: "boards",
      label: "Boards",
      description: "Open shared boards and move work through lists and cards.",
    },
    {
      id: "workspaces",
      label: "Workspaces",
      description: "Manage Kanban collaborators, roles, and workspace access.",
    },
    {
      id: "invitations",
      label: "Invitations",
      description: "Review and respond to workspace invitations.",
    },
  ];

  const searchEngines = [
    {
      id: "duckduckgo",
      label: "DuckDuckGo",
      url: "https://duckduckgo.com/?q=",
    },
    { id: "google", label: "Google", url: "https://www.google.com/search?q=" },
    { id: "bing", label: "Bing", url: "https://www.bing.com/search?q=" },
    { id: "brave", label: "Brave", url: "https://search.brave.com/search?q=" },
  ] as const;
  type SearchEngineId = (typeof searchEngines)[number]["id"];
  const searchEngineStorageKey = "pandan-search-engine";

  const productPages = [
    {
      id: "announcements",
      label: "Announcements",
      description:
        "Read homeserver notes, maintenance windows, and administrator updates.",
      code: "00",
      icon: Megaphone,
    },
    {
      id: "dashboard",
      label: "Dashboard",
      description: "Arrange widgets and see your day at a glance.",
      code: "01",
      icon: Home,
    },
    {
      id: "bookmarks",
      label: "Bookmarks",
      description: "Open shared links and keep personal shortcuts organized.",
      code: "02",
      icon: BookmarkIcon,
    },
    {
      id: "tasks",
      label: "Tasks",
      description: "Capture, organize, and complete personal to-dos.",
      code: "03",
      icon: CheckSquare2,
    },
    {
      id: "kanban",
      label: "Kanban",
      description: "Plan shared work across boards, lists, and cards.",
      code: "04",
      icon: Columns3,
    },
    {
      id: "contacts",
      label: "Contacts",
      description:
        "Keep people, contact details, and important dates together.",
      code: "05",
      icon: ContactRound,
    },
    {
      id: "calendar",
      label: "Calendar",
      description: "Review events and subscribed calendars in one schedule.",
      code: "06",
      icon: CalendarDays,
    },
    {
      id: "rss",
      label: "RSS",
      description: "Read and manage posts from your subscribed feeds.",
      code: "07",
      icon: Rss,
    },
    {
      id: "journal",
      label: "Journal",
      description: "Write private daily notes and longer entries.",
      code: "08",
      icon: BookOpen,
    },
    {
      id: "lines",
      label: "Lines",
      description: "Share short posts with people on this Pandan instance.",
      code: "09",
      icon: MessageSquareText,
    },
    {
      id: "walls",
      label: "Walls",
      description: "Browse shared wallpapers and submit your own.",
      code: "10",
      icon: Wallpaper,
    },
    {
      id: "youtube",
      label: "YouTube",
      description:
        "Follow channels and browse recent videos without distractions.",
      code: "11",
      icon: Youtube,
    },
    {
      id: "downloads",
      label: "Downloads",
      description: "Save YouTube videos or audio in a controlled local queue.",
      code: "12",
      icon: DownloadIcon,
    },
    {
      id: "podcasts",
      label: "Podcasts",
      description: "Listen to shows this instance hosts, and ask for new ones.",
      code: "13",
      icon: Podcast,
    },
    {
      id: "music",
      label: "Music",
      description: "Browse and play the music libraries linked from Jellyfin.",
      code: "14",
      icon: Music2,
    },
    {
      id: "coding",
      label: "Coding",
      description: "Track projects, repositories, and release activity.",
      code: "15",
      icon: Code2,
    },
    {
      id: "subscriptions",
      label: "Subscriptions",
      description: "Monitor recurring services, costs, and renewal dates.",
      code: "16",
      icon: ReceiptText,
    },
    {
      id: "trading",
      label: "Trading",
      description: "Plan watchlists, market notes, and trades.",
      code: "17",
      icon: ChartCandlestick,
    },
  ] as const;

  let activePage = $state<ActivePage>({ kind: "builtin", id: "dashboard" });
  let embeddedPageReloadToken = $state(0);
  let activeSection = $derived(
    activePage.kind === "builtin" ? activePage.id : null,
  );
  /** Incremented on every Lines sidebar activation, to send the page back to its timeline. */
  let linesHomeToken = $state(0);
  let contactDetailId = $state<string | null>(null);
  let calendarDetailDate = $state<string | null>(null);
  let downloadsPrefillUrl = $state("");
  let kanbanSection = $state<KanbanSection>("boards");
  let settingsCategory = $state<SettingsCategory>("preferences");
  let kanbanMenuOpen = $state(false);
  let sidebarOpen = $state(false);
  let sidebarCollapsed = $state(false);
  let sidebarElement = $state<HTMLElement>();
  let sidebarHint = $state<{
    title: string;
    description: string;
    top: number;
    source: HTMLElement;
  } | null>(null);
  let initialLoadingPending = $state(true);
  let welcomeLeaving = $state(false);
  let welcomeAnimationReady = $state(false);
  let dashboard = $derived(data.dashboard);
  let dashboardTimezone = $derived(
    normalizeTimezone(dashboard?.settings.timezone || "UTC"),
  );
  let highlightColor = $derived(
    (dashboard?.appearance.highlight_color ??
      defaultHighlightColor) as HexColor,
  );
  let focusBurstColors = $derived(deriveFocusBurstColors(highlightColor));
  let activeEmbeddedPage = $derived.by<EmbeddedPageRecord | null>(() => {
    if (activePage.kind !== "embedded") return null;
    return (
      dashboard?.embedded_pages.global.find(
        (page) => page.id === activePage.id,
      ) ??
      dashboard?.embedded_pages.personal.find(
        (page) => page.id === activePage.id,
      ) ??
      null
    );
  });
  let setupRequired = $derived(data.setup.required);
  let tasks = $derived<Task[]>(dashboard?.tasks ?? []);
  let recentTaskCompletions = $derived<TaskCompletion[]>(
    dashboard?.recent_task_completions ?? [],
  );
  let archivedTasks = $state.raw<Task[]>([]);
  let archivedTaskCount = $derived(dashboard?.archived_task_count ?? 0);
  let taskView = $state<TaskView>("active");
  let taskViewTarget = $state<TaskView>("active");
  const taskViewSwap = createViewSwap();
  let taskLabelFilter = $state("");
  let archivedTasksLoaded = $state(false);
  let loadingArchivedTasks = $state(false);
  let archivedTasksError = $state("");
  let widgets = $derived<DashboardWidget[]>(dashboard?.widgets ?? []);
  let bookmarks = $derived<Bookmark[]>(dashboard?.bookmarks ?? []);
  let savingLayout = $state(false);
  let layoutEditing = $state(false);
  let addingWidgetKind = $state<WidgetKind | "">("");
  let draggedWidgetId = $state("");
  let toastMessage = $state("");
  let toastPlacement = $state<"bottom" | "bottom-right">("bottom");
  let toastNotification = $state.raw<{
    notification: NtfyNotification;
    count: number;
  } | null>(null);
  let toastVisible = $state(false);
  let ntfyRevision = $state(0);
  let ntfyFocusedNotificationId = $state("");
  let currentTime = $state(new Date());
  let dashboardCalendarMonthOffset = $state(0);
  let dashboardCalendarData = $state.raw<CalendarResponse>({
    subscriptions: [],
    events: [],
  });
  let dashboardPaymentSubscriptions = $state.raw<PaymentSubscription[]>([]);
  let hasLoadedDashboardCalendar = false;
  let focusSubject = $state("");
  let focusDurationMinutes = $state(25);
  let focusRemainingSeconds = $state(25 * 60);
  let focusRunning = $state(false);
  let focusLeaving = $state(false);
  let focusSettingsOpen = $state(false);
  let burstIntensity = $state(1.7);
  let burstSpeed = $state(0.34);
  let burstDistort = $state(0.35);
  let burstHoverDampness = $state(0.2);
  let burstRayCount = $state(18);
  let burstPaused = $state(false);
  let authConfig = $derived<AuthenticationConfig>(data.auth);
  let authMode = $derived<AuthMode>(
    authConfig.password_login_enabled ? "login" : "register",
  );
  let authEmail = $state("");
  let authPassword = $state("");
  let authDisplayName = $state("");
  let authError = $state("");
  let authenticating = $state(false);
  let loadingScreenReady = $state(false);
  let settingsDisplayName = $state("");
  let settingsLocation = $state("");
  let settingsTimezone = $state("");
  let settingsCalendarWeekStart =
    $state<UserSettings["calendar_week_start"]>("sunday");
  let settingsTemperatureUnit =
    $state<UserSettings["temperature_unit"]>("celsius");
  let settingsLinesDefaultVisibility =
    $state<UserSettings["lines_default_visibility"]>("public");
  let settingsHighlightColor = $state<HexColor>(defaultHighlightColor);
  // The shell owns the single audio element so playback survives section changes.
  let podcastAudio = $state<HTMLAudioElement>();
  let podcastVolumeOpen = $state(false);
  let podcastVolumeControl = $state<HTMLDivElement>();
  let avatarRevision = $state(Date.now());
  let avatarAvailable = $state(true);
  let avatarFile = $state<File | null>(null);
  let avatarPreview = $state("");
  let avatarReset = $state(false);
  let wallpaperRevisions = $state<Record<WallpaperSlot, number>>({
    dashboard: 0,
    welcome: 0,
    loading: 0,
    login: 0,
  });
  let settingsError = $state("");
  let savingSettings = $state(false);
  let managedUsers = $state.raw<ManagedUser[]>([]);
  let loadingUsers = $state(false);
  let hasLoadedAdministration = false;
  let accountSessions = $state.raw<BrowserSession[]>([]);
  let loadingSessions = $state(false);
  let hasLoadedSessions = false;
  let endingSessionId = $state("");
  let sessionsError = $state("");
  let mutatingUserId = $state("");
  let pendingRemovalId = $state("");
  let adminError = $state("");
  let passwordLoginEnabled = $state(true);
  let passwordRegistrationEnabled = $state(true);
  let oidcRegistrationEnabled = $state(true);
  let savingAuthenticationSettings = $state(false);
  let commandDialog = $state<HTMLDialogElement>();
  let commandSearchInput = $state<HTMLInputElement>();
  let commandQuery = $state("");
  let commandIndex = $state(0);
  let searchEngine = $state<SearchEngineId>("duckduckgo");
  let widgetLibraryDialog = $state<HTMLDialogElement>();
  let dashboardTemplateDialog = $state<HTMLDialogElement>();
  let selectedDashboardTemplateId =
    $state<DashboardTemplateId>("daily-overview");
  let applyingDashboardTemplate = $state(false);
  let dashboardTemplateError = $state("");
  let selectedDashboardTemplate = $derived(
    dashboardTemplates.find(
      (template) => template.id === selectedDashboardTemplateId,
    ) ?? dashboardTemplates[0],
  );
  let widgetInfoKind = $state<WidgetKind | "">("");
  const widgetModeSelections = new SvelteMap<WidgetKind, WidgetSize>();
  let widgetContextMenu = $state<{
    widget: DashboardWidget;
    title: string;
    x: number;
    y: number;
  } | null>(null);
  let widgetContextMenuButton = $state<HTMLButtonElement>();
  let widgetSettingsTarget = $state<DashboardWidget | null>(null);
  const widgetEditors = new SvelteMap<string, () => void>();
  let bookmarkDialog = $state<HTMLDialogElement>();
  let bookmarkTitleInput = $state<HTMLInputElement>();
  let pendingContentDeletion = $state<UserContentScope | null>(null);
  let deletingContentScope = $state<UserContentScope | null>(null);
  let destructiveError = $state("");
  let taskEditorDialog = $state<HTMLDialogElement>();
  let taskCompletionDialog = $state<HTMLDialogElement>();
  let taskCompletionTarget = $state<Task | null>(null);
  let taskCompletionDate = $state("");
  let taskCompletionError = $state("");
  let savingTaskCompletion = $state(false);
  let focusDialog = $state<HTMLDialogElement>();
  let editingTaskId = $state<string | null>(null);
  let taskName = $state("");
  let taskDescription = $state("");
  let taskPriority = $state<Task["priority"]>("none");
  let taskDueDate = $state("");
  let taskLabels = $state("");
  let taskRepeatRule = $state<Task["repeat_rule"]>("none");
  let taskRepeatInterval = $state(1);
  let taskRepeatUnit = $state<Task["repeat_unit"]>("days");
  let taskRescheduleFrom = $state<Task["reschedule_from"]>("due_date");
  let taskSubtasks = $state<
    Array<{ id?: string; title: string; completed: boolean }>
  >([]);
  let taskAttachments = $state.raw<TaskAttachment[]>([]);
  let pendingTaskFiles = $state.raw<File[]>([]);
  let taskEditorError = $state("");
  let savingTask = $state(false);
  let taskActionId = $state("");
  let taskMenuId = $state("");
  let subtaskActionId = $state("");
  let pendingTaskDeleteId = $state("");
  let bookmarkTitle = $state("");
  let bookmarkUrl = $state("");
  let bookmarkError = $state("");
  let savingBookmark = $state(false);
  let deletingBookmarkId = $state("");
  let pendingBookmarkDeleteId = $state("");
  let toastTimer: ReturnType<typeof setTimeout> | undefined;
  let toastCleanupTimer: ReturnType<typeof setTimeout> | undefined;
  let clockTimer: ReturnType<typeof setInterval> | undefined;
  let focusTimer: ReturnType<typeof setInterval> | undefined;
  let focusExitTimer: ReturnType<typeof setTimeout> | undefined;
  let welcomeRemoveTimer: ReturnType<typeof setTimeout> | undefined;
  let loadingAnimationMinimumTimer: ReturnType<typeof setTimeout> | undefined;
  let dragSnapshot: DashboardWidget[] = [];
  const gridInstances = new SvelteMap<number, GridStack>();
  const expandedTaskIds = new SvelteSet<string>();
  const mobileNavigation = new MediaQuery("max-width: 720px", false);

  let completedCount = $derived(tasks.filter((task) => task.completed).length);
  let todayTasks = $derived(
    tasks.filter(
      (task) =>
        task.due_date !== null &&
        taskDayDistance(task.due_date, currentTime, dashboardTimezone) === 0,
    ),
  );
  let todayCompletedCount = $derived(
    todayTasks.filter((task) => task.completed).length,
  );
  let todayTaskProgress = $derived(
    todayTasks.length === 0
      ? 0
      : Math.round((todayCompletedCount / todayTasks.length) * 100),
  );
  let taskLabelOptions = $derived.by(() => {
    const visibleTasks = taskView === "active" ? tasks : archivedTasks;
    const labels = visibleTasks
      .flatMap((task) =>
        task.labels.map((label) => label.trim()).filter(Boolean),
      )
      .filter((label, index, allLabels) => allLabels.indexOf(label) === index);
    if (taskLabelFilter && !labels.includes(taskLabelFilter)) {
      labels.push(taskLabelFilter);
    }
    return labels.sort((left, right) => left.localeCompare(right));
  });
  let filteredActiveTasks = $derived(
    taskLabelFilter
      ? tasks.filter((task) => task.labels.includes(taskLabelFilter))
      : tasks,
  );
  let filteredArchivedTasks = $derived(
    taskLabelFilter
      ? archivedTasks.filter((task) => task.labels.includes(taskLabelFilter))
      : archivedTasks,
  );
  let taskDueGroups = $derived(
    groupTasksByDueDate(
      filteredActiveTasks,
      currentTime,
      dashboardTimezone,
      dashboard?.settings.calendar_week_start ?? "sunday",
    ),
  );
  let profileInitials = $derived(
    dashboard?.settings.display_name
      .split(/\s+/)
      .slice(0, 2)
      .map((part) => part[0]?.toUpperCase())
      .join("") || "ME",
  );
  let administratorCount = $derived(
    managedUsers.filter((user) => user.role === "administrator").length,
  );
  let passwordAccessEnabled = $derived(
    authConfig.password_login_enabled ||
      authConfig.password_registration_enabled,
  );
  let activeSettingsItem = $derived.by(
    () =>
      settingsGroups
        .flatMap((group) => group.items)
        .find((item) => item.id === settingsCategory) ??
      settingsGroups[0].items[0],
  );
  let activeSettingsGroup = $derived(
    settingsGroups.find((group) =>
      group.items.some((item) => item.id === settingsCategory),
    ) ?? settingsGroups[0],
  );
  let activeSectionLabel = $derived(
    activeSection === "notifications"
      ? "Notifications"
      : activeSection === "settings"
        ? "Settings"
        : (activeEmbeddedPage?.title ??
          productPages.find((item) => item.id === activeSection)?.label ??
          "Dashboard"),
  );
  let firstName = $derived(
    dashboard?.settings.display_name.trim().split(/\s+/)[0] || "there",
  );
  let loadingWelcomeName = $state("");
  let loadingWelcomeDisplayName = $derived(
    loadingWelcomeName ||
      dashboard?.settings.display_name.trim().split(/\s+/)[0] ||
      "there",
  );
  let loadingOverlayVisible = $derived(
    (Boolean(dashboard) && initialLoadingPending) ||
      (authenticating && loadingScreenReady),
  );
  let commandItems = $derived.by<CommandItem[]>(() => {
    const items: CommandItem[] = productPages.map((page) => ({
      id: `page:${page.id}`,
      group: "PAGES",
      label: page.label,
      hint: page.code,
      keywords: `${page.label} ${page.code} ${page.description}`,
      run: () => openProductPage(page.id),
    }));

    for (const submenuItem of kanbanSubmenuItems) {
      items.push({
        id: `kanban:${submenuItem.id}`,
        group: "PAGES",
        label: `Kanban / ${submenuItem.label}`,
        hint: "03",
        keywords: `kanban ${submenuItem.label} ${submenuItem.description}`,
        run: () => openKanbanSection(submenuItem.id),
      });
    }

    items.push({
      id: "page:notifications",
      group: "PAGES",
      label: "Notifications",
      hint: "NTFY",
      keywords: "notifications ntfy alerts topics inbox archive",
      run: () => openNotificationCenter(),
    });

    for (const page of dashboard?.embedded_pages.global ?? []) {
      items.push({
        id: `embedded:global:${page.id}`,
        group: "PAGES",
        label: page.title,
        hint: "GLOBAL · CUSTOM",
        keywords: `${page.title} ${page.description} global custom embedded`,
        run: () => openEmbeddedPage(page.id),
      });
    }
    for (const page of dashboard?.embedded_pages.personal ?? []) {
      items.push({
        id: `embedded:personal:${page.id}`,
        group: "PAGES",
        label: page.title,
        hint: "PERSONAL · CUSTOM",
        keywords: `${page.title} ${page.description} personal custom embedded`,
        run: () => openEmbeddedPage(page.id),
      });
    }

    items.push(
      {
        id: "action:new-task",
        group: "ACTIONS",
        label: "New task",
        hint: "+",
        keywords: "new task create todo add",
        run: () => {
          openProductPage("tasks");
          openTaskEditor();
        },
      },
      {
        id: "action:focus",
        group: "ACTIONS",
        label: "Start focus session",
        hint: "+",
        keywords: "focus timer pomodoro session deep work",
        run: startFocusSession,
      },
      {
        id: "action:add-widget",
        group: "ACTIONS",
        label: "Add dashboard widget",
        hint: "+",
        keywords: "add widget dashboard library",
        run: () => {
          openProductPage("dashboard");
          openWidgetLibrary();
        },
      },
      {
        id: "action:edit-layout",
        group: "ACTIONS",
        label: layoutEditing
          ? "Exit dashboard edit mode"
          : "Edit dashboard layout",
        hint: "+",
        keywords: "edit layout dashboard arrange move resize grid",
        run: () => {
          openProductPage("dashboard");
          void toggleLayoutEditing();
        },
      },
      {
        id: "action:settings",
        group: "ACTIONS",
        label: "Account settings",
        hint: "+",
        keywords:
          "settings account preferences profile sessions data administration network",
        run: () => openSettings("preferences"),
      },
      {
        id: "action:sign-out",
        group: "ACTIONS",
        label: "Sign out",
        hint: "+",
        keywords: "sign out log out logout leave",
        run: () => void signOut(),
      },
    );

    return items;
  });

  let commandResults = $derived.by<CommandItem[]>(() => {
    const query = commandQuery.trim();
    const needle = query.toLowerCase();
    const matches = needle
      ? commandItems.filter((item) =>
          item.keywords.toLowerCase().includes(needle),
        )
      : commandItems;
    if (!query) return matches;
    const engine =
      searchEngines.find((option) => option.id === searchEngine) ??
      searchEngines[0];
    return [
      ...matches,
      {
        id: "web:search",
        group: "WEB",
        label: `Search “${query}” on ${engine.label}`,
        hint: "↗",
        keywords: query,
        run: () => {
          window.open(
            `${engine.url}${encodeURIComponent(query)}`,
            "_blank",
            "noopener,noreferrer",
          );
        },
      },
    ];
  });

  let hasLocalCommandMatches = $derived(
    commandResults.some((item) => item.group !== "WEB"),
  );

  let commandGroups = $derived.by(() => {
    const order: CommandGroup[] = ["PAGES", "ACTIONS", "WEB"];
    return order
      .map((group) => ({
        group,
        items: commandResults.filter((item) => item.group === group),
      }))
      .filter((entry) => entry.items.length > 0);
  });
  let dashboardMonitorTimezones = $derived.by(() => {
    const configured = dashboard?.settings.sidebar_timezones ?? [];
    const source =
      configured.length > 0
        ? configured
        : [dashboard?.settings.timezone || "UTC"];
    return [...new Set(source.map(normalizeTimezone))];
  });
  let dashboardClocks = $derived(
    dashboardMonitorTimezones.map((timezone) => ({
      timezone,
      ...clockDisplay(currentTime, timezone),
    })),
  );
  let dashboardCalendarDate = $derived(
    dateInTimezone(currentTime, dashboardTimezone),
  );
  let dashboardCalendarWeekStart = $derived(
    dashboard?.settings.calendar_week_start ?? "sunday",
  );
  let dashboardCalendarWeekdays = $derived(
    dashboardCalendarWeekdayLabels[dashboardCalendarWeekStart],
  );
  let dashboardCalendarCursor = $derived(
    new Date(
      dashboardCalendarDate.getFullYear(),
      dashboardCalendarDate.getMonth() + dashboardCalendarMonthOffset,
      1,
    ),
  );
  let dateLabel = $derived(
    new Intl.DateTimeFormat("en", {
      timeZone: dashboardTimezone,
      weekday: "short",
      month: "short",
      day: "numeric",
    }).format(currentTime),
  );
  let timeLabel = $derived(
    new Intl.DateTimeFormat("en", {
      timeZone: dashboardTimezone,
      hour: "2-digit",
      minute: "2-digit",
      second: "2-digit",
      hour12: false,
    }).format(currentTime),
  );
  let timezoneLabel = $derived(
    new Intl.DateTimeFormat("en", {
      timeZone: dashboardTimezone,
      timeZoneName: "short",
    })
      .formatToParts(currentTime)
      .find((part) => part.type === "timeZoneName")?.value ?? dashboardTimezone,
  );
  let dashboardCalendarMonthLabel = $derived(
    new Intl.DateTimeFormat("en", {
      month: "long",
      year: "numeric",
    }).format(dashboardCalendarCursor),
  );
  let dashboardCalendarDays = $derived(
    buildDashboardCalendarMonth(
      dashboardCalendarCursor,
      dashboardCalendarDate,
      dashboardCalendarWeekStart,
    ),
  );
  let dashboardSubscriptionPaymentDates = $derived.by(() => {
    const firstDay = dashboardCalendarDays[0]?.key;
    const lastDay =
      dashboardCalendarDays[dashboardCalendarDays.length - 1]?.key;
    if (!firstDay || !lastDay) return [];
    return dashboardPaymentSubscriptions.flatMap((subscription) =>
      paymentDateKeysBetween(subscription, firstDay, lastDay),
    );
  });
  let dashboardCalendarEventsByDate = $derived(
    summarizeDashboardCalendarEvents(
      tasks,
      dashboardCalendarData.events,
      dashboardSubscriptionPaymentDates,
      dashboardTimezone,
    ),
  );
  let focusTimeLabel = $derived(formatFocusTime(focusRemainingSeconds));
  let focusProgress = $derived(
    focusDurationMinutes === 0
      ? 0
      : Math.max(
          0,
          Math.min(
            100,
            ((focusDurationMinutes * 60 - focusRemainingSeconds) /
              (focusDurationMinutes * 60)) *
              100,
          ),
        ),
  );
  let focusSessionStatus = $derived(
    focusRemainingSeconds <= 0
      ? "COMPLETE"
      : focusRunning
        ? "IN FOCUS"
        : "PAUSED",
  );

  onMount(() => {
    sidebarCollapsed =
      localStorage.getItem("pandan-sidebar-collapsed") === "true";
    const savedPage = localStorage.getItem("pandan-active-section");
    const savedBuiltin = savedPage?.startsWith("builtin:")
      ? savedPage.slice("builtin:".length)
      : savedPage;
    const savedEmbedded = savedPage?.startsWith("embedded:")
      ? savedPage.slice("embedded:".length)
      : null;
    if (savedBuiltin === "settings") {
      openSettings("preferences");
    } else if (productPages.some((item) => item.id === savedBuiltin)) {
      activePage = { kind: "builtin", id: savedBuiltin as ProductPage };
      kanbanMenuOpen = savedBuiltin === "kanban";
    } else if (
      savedEmbedded &&
      [
        ...(dashboard?.embedded_pages.global ?? []),
        ...(dashboard?.embedded_pages.personal ?? []),
      ].some((page) => page.id === savedEmbedded)
    ) {
      activePage = { kind: "embedded", id: savedEmbedded };
    }
    const savedEngine = localStorage.getItem(searchEngineStorageKey);
    if (savedEngine && searchEngines.some((item) => item.id === savedEngine)) {
      searchEngine = savedEngine as SearchEngineId;
    }
    clockTimer = setInterval(() => (currentTime = new Date()), 1_000);
    const savedFocusDuration = Number(
      localStorage.getItem("pandan-focus-duration"),
    );
    if (
      Number.isInteger(savedFocusDuration) &&
      savedFocusDuration >= 1 &&
      savedFocusDuration <= 240
    ) {
      focusDurationMinutes = savedFocusDuration;
      focusRemainingSeconds = savedFocusDuration * 60;
    }
    const currentUrl = new URL(window.location.href);
    const oidcError = currentUrl.searchParams.get("auth_error");
    if (oidcError) {
      authError =
        oidcError === "oidc_access_denied"
          ? "Single sign-on was cancelled."
          : oidcError === "oidc_registration_disabled"
            ? "New accounts cannot be created with single sign-on."
            : "Single sign-on could not be completed. Please try again.";
      currentUrl.searchParams.delete("auth_error");
      window.history.replaceState(
        {},
        "",
        `${currentUrl.pathname}${currentUrl.search}${currentUrl.hash}`,
      );
    }
    if (dashboard) {
      refreshPrivateWallpaperRevisions();
      void loadDashboardCalendar();
      void showInitialLoadingScreen();
    } else {
      initialLoadingPending = false;
    }
  });

  onDestroy(() => {
    clearAvatarDraft();
    clearTimeout(toastTimer);
    clearTimeout(toastCleanupTimer);
    clearTimeout(welcomeRemoveTimer);
    clearTimeout(loadingAnimationMinimumTimer);
    clearInterval(clockTimer);
    clearInterval(focusTimer);
    clearTimeout(focusExitTimer);
    taskViewSwap.cancel();
  });

  function clockDisplay(date: Date, timezone: string) {
    let formatter: Intl.DateTimeFormat;
    try {
      formatter = new Intl.DateTimeFormat("en", {
        timeZone: timezone,
        hour: "2-digit",
        minute: "2-digit",
        second: "2-digit",
        hour12: false,
      });
    } catch {
      return clockDisplay(date, "UTC");
    }
    const parts = formatter.formatToParts(date);
    const value = (type: Intl.DateTimeFormatPartTypes) =>
      Number(parts.find((part) => part.type === type)?.value ?? 0);
    const hour = value("hour") % 12;
    const minute = value("minute");
    const second = value("second");
    return {
      hourAngle: hour * 30 + minute * 0.5,
      minuteAngle: minute * 6 + second * 0.1,
      secondAngle: second * 6,
      label: new Intl.DateTimeFormat("en", {
        timeZone: timezone,
        hour: "2-digit",
        minute: "2-digit",
        hour12: false,
      }).format(date),
      zone: timezone.split("/").at(-1)?.replaceAll("_", " ") ?? timezone,
    };
  }

  function normalizeTimezone(timezone: string) {
    try {
      new Intl.DateTimeFormat("en", { timeZone: timezone }).format();
      return timezone;
    } catch {
      return "UTC";
    }
  }

  function dateInTimezone(date: Date, timezone: string) {
    const parts = new Intl.DateTimeFormat("en", {
      timeZone: timezone,
      year: "numeric",
      month: "numeric",
      day: "numeric",
    }).formatToParts(date);
    const value = (type: Intl.DateTimeFormatPartTypes) =>
      Number(parts.find((part) => part.type === type)?.value ?? 0);
    return new Date(value("year"), value("month") - 1, value("day"));
  }

  function dashboardCalendarDateKey(date: Date) {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, "0");
    const day = String(date.getDate()).padStart(2, "0");
    return `${year}-${month}-${day}`;
  }

  function buildDashboardCalendarMonth(
    month: Date,
    todayReference: Date,
    firstWeekday: UserSettings["calendar_week_start"],
  ): DashboardCalendarDay[] {
    const first = new Date(month.getFullYear(), month.getMonth(), 1);
    const offset =
      firstWeekday === "sunday" ? first.getDay() : (first.getDay() + 6) % 7;
    const start = new Date(month.getFullYear(), month.getMonth(), 1 - offset);
    const today = dashboardCalendarDateKey(todayReference);

    return Array.from({ length: 42 }, (_, index) => {
      const date = new Date(
        start.getFullYear(),
        start.getMonth(),
        start.getDate() + index,
      );
      const key = dashboardCalendarDateKey(date);
      return {
        key,
        day: date.getDate(),
        currentMonth:
          date.getFullYear() === month.getFullYear() &&
          date.getMonth() === month.getMonth(),
        today: key === today,
      };
    });
  }

  function dashboardCalendarEventDateKey(
    event: CalendarEvent,
    timezone: string,
  ) {
    if (event.all_day) return event.start_at.slice(0, 10);
    const date = new Date(event.start_at);
    return Number.isNaN(date.valueOf())
      ? event.start_at.slice(0, 10)
      : dashboardCalendarDateKey(dateInTimezone(date, timezone));
  }

  function summarizeDashboardCalendarEvents(
    datedTasks: Task[],
    calendarEvents: CalendarEvent[],
    subscriptionPaymentDates: string[],
    timezone: string,
  ) {
    const summaries: Record<string, DashboardCalendarEventSummary> = {};
    const add = (key: string, color: string) => {
      const summary = summaries[key] ?? { count: 0, colors: [] };
      summary.count += 1;
      if (!summary.colors.includes(color) && summary.colors.length < 3) {
        summary.colors.push(color);
      }
      summaries[key] = summary;
    };

    for (const task of datedTasks) {
      if (task.due_date) add(task.due_date, "var(--accent)");
    }
    for (const event of calendarEvents) {
      add(dashboardCalendarEventDateKey(event, timezone), event.calendar_color);
    }
    for (const paymentDate of subscriptionPaymentDates) {
      add(paymentDate, PAYMENT_CALENDAR_COLOR);
    }
    return summaries;
  }

  function changeDashboardCalendarMonth(offset: number) {
    dashboardCalendarMonthOffset += offset;
  }

  function showCurrentDashboardCalendarMonth() {
    dashboardCalendarMonthOffset = 0;
  }

  function clearDashboardCalendarState() {
    dashboardCalendarMonthOffset = 0;
    dashboardCalendarData = { subscriptions: [], events: [] };
    dashboardPaymentSubscriptions = [];
    hasLoadedDashboardCalendar = false;
  }

  async function loadDashboardCalendar() {
    if (!dashboard) return;
    try {
      const [nextCalendar, nextPaymentSubscriptions] = await Promise.all([
        fetchCalendar(),
        fetchPaymentSubscriptions().catch(() => []),
      ]);
      dashboardCalendarData = nextCalendar;
      dashboardPaymentSubscriptions = nextPaymentSubscriptions;
      hasLoadedDashboardCalendar = true;
    } catch {
      if (!hasLoadedDashboardCalendar) {
        dashboardCalendarData = { subscriptions: [], events: [] };
        dashboardPaymentSubscriptions = [];
      }
    }
  }

  function taskDayDistance(dueDate: string, reference: Date, timezone: string) {
    const [year, month, day] = dueDate.split("-").map(Number);
    const dueDay = Date.UTC(year, month - 1, day);
    let referenceParts: Intl.DateTimeFormatPart[];
    try {
      referenceParts = new Intl.DateTimeFormat("en", {
        timeZone: timezone,
        year: "numeric",
        month: "numeric",
        day: "numeric",
      }).formatToParts(reference);
    } catch {
      return taskDayDistance(dueDate, reference, "UTC");
    }
    const referenceValue = (type: Intl.DateTimeFormatPartTypes) =>
      Number(referenceParts.find((part) => part.type === type)?.value ?? 0);
    const referenceDay = Date.UTC(
      referenceValue("year"),
      referenceValue("month") - 1,
      referenceValue("day"),
    );
    return Math.round((dueDay - referenceDay) / 86_400_000);
  }

  // The largest whole unit only: a task 3 years and 2 months out reads
  // "3 years", never a compound span. Months are counted on the calendar
  // rather than by dividing days, so the same day of a later month is a
  // whole month regardless of how long that month happens to be.
  function taskDueDistance(dueDate: string, reference: Date, timezone: string) {
    const days = taskDayDistance(dueDate, reference, timezone);
    if (days === 0) return { days: 0, unit: "day" as const, value: 0 };

    const [dueYear, dueMonth, dueDay] = dueDate.split("-").map(Number);
    const today = dateInTimezone(reference, timezone);
    const earlier =
      days > 0
        ? {
            year: today.getFullYear(),
            month: today.getMonth() + 1,
            day: today.getDate(),
          }
        : { year: dueYear, month: dueMonth, day: dueDay };
    const later =
      days > 0
        ? { year: dueYear, month: dueMonth, day: dueDay }
        : {
            year: today.getFullYear(),
            month: today.getMonth() + 1,
            day: today.getDate(),
          };

    let months =
      (later.year - earlier.year) * 12 + (later.month - earlier.month);
    if (later.day < earlier.day) months -= 1;
    const years = Math.floor(months / 12);

    if (years >= 1) return { days, unit: "year" as const, value: years };
    if (months >= 1) return { days, unit: "month" as const, value: months };
    return { days, unit: "day" as const, value: Math.abs(days) };
  }

  function groupTasksByDueDate(
    items: Task[],
    reference: Date,
    timezone: string,
    weekStart: UserSettings["calendar_week_start"],
  ): TaskDueGroup[] {
    const groups: TaskDueGroup[] = [
      {
        id: "overdue",
        label: "Overdue",
        range: "Past the due date",
        tasks: [],
      },
      {
        id: "today",
        label: "Due Today",
        range: "Due before the day ends",
        tasks: [],
      },
      {
        id: "this-week",
        label: "Due This Week",
        range: "Before this week ends",
        tasks: [],
      },
      {
        id: "this-month",
        label: "Due This Month",
        range: "Before this month ends",
        tasks: [],
      },
      {
        id: "future",
        label: "Future",
        range: "Beyond this month",
        tasks: [],
      },
      {
        id: "never",
        label: "Never Due",
        range: "No due date",
        tasks: [],
      },
    ];

    // Both windows are the remainder of the current calendar period, so the
    // labels stay literally true: a task six days out that lands in next
    // week's Monday is not "this week". Either window can be zero days long
    // on the final day of its period, and the empty bucket is then hidden.
    const today = dateInTimezone(reference, timezone);
    const weekdayIndex =
      weekStart === "monday" ? (today.getDay() + 6) % 7 : today.getDay();
    const daysLeftInWeek = 6 - weekdayIndex;
    const daysLeftInMonth =
      new Date(today.getFullYear(), today.getMonth() + 1, 0).getDate() -
      today.getDate();

    for (const task of items) {
      if (!task.due_date) {
        groups[5].tasks.push(task);
        continue;
      }
      const daysAway = taskDayDistance(task.due_date, reference, timezone);
      const groupIndex =
        daysAway < 0
          ? 0
          : daysAway === 0
            ? 1
            : daysAway <= daysLeftInWeek
              ? 2
              : daysAway <= daysLeftInMonth
                ? 3
                : 4;
      groups[groupIndex].tasks.push(task);
    }

    return groups.filter((group) => group.tasks.length > 0);
  }

  function formatFocusTime(totalSeconds: number) {
    const minutes = Math.floor(totalSeconds / 60);
    const seconds = totalSeconds % 60;
    return `${String(minutes).padStart(2, "0")}:${String(seconds).padStart(2, "0")}`;
  }

  function stopFocusTimer() {
    focusRunning = false;
    clearInterval(focusTimer);
    focusTimer = undefined;
  }

  function setFocusDuration(minutes: number) {
    if (focusRunning) return;
    const duration = Math.min(240, Math.max(1, Math.round(minutes || 1)));
    focusDurationMinutes = duration;
    focusRemainingSeconds = duration * 60;
    localStorage.setItem("pandan-focus-duration", String(duration));
  }

  function toggleFocusTimer() {
    if (focusRunning) {
      stopFocusTimer();
      return;
    }
    if (focusRemainingSeconds <= 0) {
      focusRemainingSeconds = focusDurationMinutes * 60;
    }
    focusRunning = true;
    focusTimer = setInterval(() => {
      if (focusRemainingSeconds <= 1) {
        focusRemainingSeconds = 0;
        stopFocusTimer();
        showToast(
          focusSubject.trim()
            ? `Focus complete: ${focusSubject.trim()}`
            : "Focus session complete",
        );
        return;
      }
      focusRemainingSeconds -= 1;
    }, 1_000);
  }

  function resetFocusTimer() {
    stopFocusTimer();
    focusRemainingSeconds = focusDurationMinutes * 60;
  }

  function resetBurstControls() {
    burstIntensity = 1.7;
    burstSpeed = 0.34;
    burstDistort = 0.35;
    burstHoverDampness = 0.2;
    burstRayCount = 18;
    burstPaused = false;
  }

  function captureFocusDialog(node: HTMLDialogElement) {
    focusDialog = node;
    return () => {
      focusDialog = undefined;
    };
  }

  function startFocusSession() {
    focusSubject = focusSubject.trim() || "Deep work";
    focusRemainingSeconds = focusDurationMinutes * 60;
    focusLeaving = false;
    focusSettingsOpen = false;
    if (!focusDialog?.open) focusDialog?.showModal();
    toggleFocusTimer();
  }

  function startDashboardFocusSession(subject: string, minutes: number) {
    focusSubject = subject;
    setFocusDuration(minutes);
    startFocusSession();
  }

  function endFocusSession() {
    const sessionWasOpen = focusDialog?.open ?? false;
    if (!sessionWasOpen || focusLeaving) return;

    stopFocusTimer();
    const closeSession = () => {
      clearTimeout(focusExitTimer);
      focusExitTimer = undefined;
      focusDialog?.close();
      focusLeaving = false;
      focusSettingsOpen = false;
      focusRemainingSeconds = focusDurationMinutes * 60;
      showToast("Focus session ended");
    };

    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      closeSession();
      return;
    }

    focusLeaving = true;
    focusExitTimer = setTimeout(closeSession, 420);
  }

  async function showInitialLoadingScreen() {
    authenticating = true;
    loadingScreenReady = true;
    setLoadingWelcomeName();
    welcomeLeaving = false;
    welcomeAnimationReady = false;
    try {
      await tick();
      await runWelcomeAnimation();
      await finishLoadingScreen();
    } finally {
      initialLoadingPending = false;
      loadingScreenReady = false;
      authenticating = false;
      welcomeLeaving = false;
      welcomeAnimationReady = false;
    }
  }

  function setLoadingWelcomeName() {
    loadingWelcomeName =
      authDisplayName.trim().split(/\s+/)[0] ||
      dashboard?.settings.display_name.trim().split(/\s+/)[0] ||
      authEmail.split("@")[0] ||
      "there";
  }

  function waitForLoadingScreen() {
    clearTimeout(loadingAnimationMinimumTimer);
    return new Promise<void>((resolve) => {
      loadingAnimationMinimumTimer = setTimeout(resolve, 2_700);
    });
  }

  async function runWelcomeAnimation() {
    await prepareWelcomeWallpaper();
    welcomeAnimationReady = true;
    await tick();
    await waitForLoadingScreen();
  }

  function finishLoadingScreen() {
    clearTimeout(welcomeRemoveTimer);
    welcomeLeaving = true;
    return new Promise<void>((resolve) => {
      welcomeRemoveTimer = setTimeout(resolve, 600);
    });
  }

  function preloadImage(source: string) {
    return new Promise<boolean>((resolve) => {
      const image = new Image();
      let settled = false;
      const finish = (loaded: boolean) => {
        if (settled) return;
        settled = true;
        image.onload = null;
        image.onerror = null;
        resolve(loaded);
      };
      image.decoding = "async";
      image.onload = () => {
        void image
          .decode()
          .catch(() => undefined)
          .finally(() => finish(true));
      };
      image.onerror = () => finish(false);
      image.src = source;
    });
  }

  async function prepareWelcomeWallpaper() {
    const fallback = "/wired-terminal-wallpaper.png";
    const source = wallpaperSource("welcome");
    const loaded = await preloadImage(source);
    if (!loaded && source !== fallback) {
      await preloadImage(fallback);
    }
  }

  $effect(() => {
    document.documentElement.style.setProperty(
      "--highlight-base",
      highlightColor,
    );
  });

  $effect(() => {
    const favicon = document.getElementById(
      "pandan-favicon",
    ) as HTMLLinkElement | null;
    if (!favicon) return;
    if (authConfig.has_favicon) {
      favicon.href = brandAssetUrl("favicon", authConfig.branding_updated_at);
      favicon.sizes.value = "any";
      if (authConfig.favicon_content_type) {
        favicon.type = authConfig.favicon_content_type;
      } else {
        favicon.removeAttribute("type");
      }
      return;
    }
    favicon.href = "/favicon-32.png";
    favicon.sizes.value = "32x32";
    favicon.type = "image/png";
  });

  function brandLogoUrl() {
    return brandAssetUrl("logo", authConfig.branding_updated_at);
  }

  function refreshPrivateWallpaperRevisions() {
    const revision = Date.now();
    wallpaperRevisions.dashboard = revision;
    wallpaperRevisions.welcome = revision;
    wallpaperRevisions.loading = revision;
  }

  function openWallsFromAppearance() {
    openProductPage("walls");
  }

  async function handleWallApplied(slot: WallSlot) {
    // Applying a wall does not change the wallpaper URL, so without a fresh revision the
    // browser keeps serving the previous image and the background appears not to change.
    wallpaperRevisions[slot] = Date.now();
    if (slot === "login") {
      if (dashboard) {
        dashboard = {
          ...dashboard,
          appearance: { ...dashboard.appearance, has_login_wallpaper: true },
        };
      }
      showToast("Login screen updated");
      return;
    }
    if (dashboard) {
      dashboard = {
        ...dashboard,
        appearance: { ...dashboard.appearance, has_welcome_wallpaper: true },
      };
    }
    await prepareWelcomeWallpaper();
    showToast("Background updated");
  }

  $effect(() => {
    if (!podcastAudio) return;
    podcastPlayer.attach(podcastAudio);
    podcastPlayer.setPlaybackRate(
      dashboard?.settings.podcast_playback_rate ?? 1,
    );
  });

  // The volume popover is a transient surface, so it closes on Escape or on a pointer
  // press anywhere outside it. The listeners only exist while it is open.
  $effect(() => {
    if (!podcastVolumeOpen) return;
    const dismiss = (event: PointerEvent) => {
      const target = event.target;
      if (target instanceof Node && podcastVolumeControl?.contains(target))
        return;
      podcastVolumeOpen = false;
    };
    const escape = (event: KeyboardEvent) => {
      if (event.key !== "Escape") return;
      event.stopPropagation();
      podcastVolumeOpen = false;
    };
    globalThis.addEventListener("pointerdown", dismiss);
    globalThis.addEventListener("keydown", escape, true);
    return () => {
      globalThis.removeEventListener("pointerdown", dismiss);
      globalThis.removeEventListener("keydown", escape, true);
    };
  });

  // Closing the player must not leave its popover orphaned on screen.
  $effect(() => {
    if (!podcastPlayer.source) podcastVolumeOpen = false;
  });

  // A position is written on an interval while playing; this catches the tail end
  // when the tab is closed or backgrounded between writes.
  $effect(() => {
    const flush = () => void podcastPlayer.flushNow();
    globalThis.addEventListener("pagehide", flush);
    document.addEventListener("visibilitychange", flush);
    return () => {
      globalThis.removeEventListener("pagehide", flush);
      document.removeEventListener("visibilitychange", flush);
    };
  });

  /** Applies a playback speed immediately and remembers it for the next session. */
  async function savePlaybackRate(rate: number) {
    podcastPlayer.setPlaybackRate(rate);
    if (!dashboard) return;
    try {
      const settings = await updateUserSettings({
        display_name: dashboard.settings.display_name,
        location: dashboard.settings.location,
        timezone: dashboard.settings.timezone,
        temperature_unit: dashboard.settings.temperature_unit,
        lines_default_visibility: dashboard.settings.lines_default_visibility,
        podcast_playback_rate: rate,
      });
      dashboard = { ...dashboard, settings };
    } catch {
      // Speed already applied locally; remembering it is a convenience, not a
      // reason to interrupt playback.
    }
  }

  function openProductPage(page: ProductPage) {
    // Lines keeps its own screen stack, so choosing it in the sidebar has to ask the
    // page for the timeline even when it is already the active section.
    if (page === "lines") linesHomeToken += 1;
    if (activeSection === "settings" && page !== "settings") {
      clearUserSettingsDrafts();
    }
    activePage = { kind: "builtin", id: page };
    if (page === "dashboard") void loadDashboardCalendar();
    if (page !== "contacts") contactDetailId = null;
    if (page !== "calendar") calendarDetailDate = null;
    if (page !== "notifications") ntfyFocusedNotificationId = "";
    sidebarOpen = false;
    taskMenuId = "";
    pendingTaskDeleteId = "";
    localStorage.setItem("pandan-active-section", `builtin:${page}`);
  }

  function openDownload(url: string) {
    downloadsPrefillUrl = url;
    openProductPage("downloads");
  }

  function openNotificationCenter(notificationId = "") {
    ntfyFocusedNotificationId = notificationId;
    openProductPage("notifications");
  }

  function openEmbeddedPage(pageId: string) {
    embeddedPageReloadToken += 1;
    activePage = { kind: "embedded", id: pageId };
    contactDetailId = null;
    calendarDetailDate = null;
    sidebarOpen = false;
    taskMenuId = "";
    pendingTaskDeleteId = "";
    localStorage.setItem("pandan-active-section", `embedded:${pageId}`);
  }

  function openKanbanSection(nextSection: KanbanSection) {
    kanbanSection = nextSection;
    kanbanMenuOpen = true;
    openProductPage("kanban");
  }

  function openCalendarTask(task: Task) {
    openProductPage("tasks");
    openTaskEditor(task);
  }

  function openCalendarContact(contactId: string) {
    contactDetailId = contactId;
    openProductPage("contacts");
  }

  function openDashboardCalendarDate(date: string) {
    calendarDetailDate = date;
    openProductPage("calendar");
  }

  function toggleSidebar() {
    if (mobileNavigation.current) {
      sidebarOpen = !sidebarOpen;
      return;
    }
    sidebarOpen = false;
    sidebarCollapsed = !sidebarCollapsed;
    localStorage.setItem("pandan-sidebar-collapsed", String(sidebarCollapsed));
  }

  function captureSidebar(node: HTMLElement) {
    sidebarElement = node;
    return () => {
      sidebarElement = undefined;
      sidebarHint = null;
    };
  }

  function sidebarHintTarget(event: Event) {
    if (!(event.target instanceof Element)) return null;
    return event.target.closest<HTMLElement>("[data-sidebar-title]");
  }

  function showSidebarHint(event: Event) {
    const source = sidebarHintTarget(event);
    const title = source?.dataset.sidebarTitle;
    const description = source?.dataset.sidebarDescription;
    if (!source || !sidebarElement || !title || !description) return;

    const sidebarBounds = sidebarElement.getBoundingClientRect();
    const sourceBounds = source.getBoundingClientRect();
    const sourceCenter =
      sourceBounds.top - sidebarBounds.top + sourceBounds.height / 2;
    const edgeInset = 58;
    sidebarHint = {
      title,
      description,
      top: Math.max(
        edgeInset,
        Math.min(sidebarBounds.height - edgeInset, sourceCenter),
      ),
      source,
    };
  }

  function hideSidebarHint(event: PointerEvent | FocusEvent) {
    const source = sidebarHintTarget(event);
    const nextTarget = event.relatedTarget;
    if (source && nextTarget instanceof Node && source.contains(nextTarget)) {
      return;
    }
    if (sidebarHint?.source === source) sidebarHint = null;
  }

  function showToast(
    message: string,
    placement: "bottom" | "bottom-right" = "bottom",
    duration = 1800,
  ) {
    toastMessage = message;
    toastNotification = null;
    toastPlacement = placement;
    showToastFor(duration);
  }

  function showNotificationToast(
    notification: NtfyNotification,
    count: number,
  ) {
    toastMessage = "";
    toastNotification = { notification, count };
    toastPlacement = "bottom-right";
    showToastFor(5200);
  }

  function openToastNotification() {
    const notificationId = toastNotification?.notification.id;
    if (!notificationId) return;
    clearTimeout(toastTimer);
    clearTimeout(toastCleanupTimer);
    toastVisible = false;
    toastCleanupTimer = setTimeout(() => {
      toastMessage = "";
      toastNotification = null;
    }, 420);
    openNotificationCenter(notificationId);
  }

  function showToastFor(duration: number) {
    clearTimeout(toastTimer);
    clearTimeout(toastCleanupTimer);
    toastVisible = true;
    toastTimer = setTimeout(() => {
      toastVisible = false;
      toastCleanupTimer = setTimeout(() => {
        toastMessage = "";
        toastNotification = null;
      }, 420);
    }, duration);
  }

  async function openCommand() {
    commandQuery = "";
    commandIndex = 0;
    commandDialog?.showModal();
    await tick();
    commandSearchInput?.focus();
  }

  function selectSearchEngine(event: Event) {
    searchEngine = (event.currentTarget as HTMLSelectElement)
      .value as SearchEngineId;
    localStorage.setItem(searchEngineStorageKey, searchEngine);
    commandSearchInput?.focus();
  }

  function captureCommandDialog(node: HTMLDialogElement) {
    commandDialog = node;
    return () => {
      commandDialog = undefined;
    };
  }

  function captureCommandSearchInput(node: HTMLInputElement) {
    commandSearchInput = node;
    return () => {
      commandSearchInput = undefined;
    };
  }

  function handleCommandSearchKeydown(event: KeyboardEvent) {
    if (commandResults.length === 0) return;
    if (event.key === "ArrowDown") {
      event.preventDefault();
      commandIndex = (commandIndex + 1) % commandResults.length;
      return;
    }
    if (event.key === "ArrowUp") {
      event.preventDefault();
      commandIndex =
        (commandIndex - 1 + commandResults.length) % commandResults.length;
      return;
    }
    if (event.key !== "Enter") return;
    event.preventDefault();
    runCommand(commandResults[commandIndex] ?? commandResults[0]);
  }

  function captureWidgetLibraryDialog(node: HTMLDialogElement) {
    widgetLibraryDialog = node;
    return () => {
      widgetLibraryDialog = undefined;
    };
  }

  function captureDashboardTemplateDialog(node: HTMLDialogElement) {
    dashboardTemplateDialog = node;
    return () => {
      dashboardTemplateDialog = undefined;
    };
  }

  function captureBookmarkDialog(node: HTMLDialogElement) {
    bookmarkDialog = node;
    return () => {
      bookmarkDialog = undefined;
    };
  }

  function captureBookmarkTitleInput(node: HTMLInputElement) {
    bookmarkTitleInput = node;
    return () => {
      bookmarkTitleInput = undefined;
    };
  }

  function captureTaskEditorDialog(node: HTMLDialogElement) {
    taskEditorDialog = node;
    return () => {
      taskEditorDialog = undefined;
    };
  }

  function captureTaskCompletionDialog(node: HTMLDialogElement) {
    taskCompletionDialog = node;
    return () => {
      taskCompletionDialog = undefined;
    };
  }

  function resetTaskCompletionDialog() {
    taskCompletionTarget = null;
    taskCompletionDate = "";
    taskCompletionError = "";
    savingTaskCompletion = false;
  }

  function taskCurrentDate() {
    return dashboardCalendarDateKey(
      dateInTimezone(
        currentTime,
        normalizeTimezone(dashboard?.settings.timezone || "UTC"),
      ),
    );
  }

  function openTaskCompletionDialog(task: Task) {
    closeTaskMenu();
    taskCompletionTarget = task;
    taskCompletionDate = task.completed
      ? (task.last_completed_on ?? taskCurrentDate())
      : taskCurrentDate();
    taskCompletionError = "";
    taskCompletionDialog?.showModal();
  }

  function resetTaskEditor() {
    editingTaskId = null;
    taskName = "";
    taskDescription = "";
    taskPriority = "none";
    taskDueDate = "";
    taskLabels = "";
    taskRepeatRule = "none";
    taskRepeatInterval = 1;
    taskRepeatUnit = "days";
    taskRescheduleFrom = "due_date";
    taskSubtasks = [];
    taskAttachments = [];
    pendingTaskFiles = [];
    taskEditorError = "";
  }

  function openTaskEditor(task?: Task) {
    resetTaskEditor();
    taskMenuId = "";
    pendingTaskDeleteId = "";
    if (task) {
      editingTaskId = task.id;
      taskName = task.title;
      taskDescription = task.description;
      taskPriority = task.priority;
      taskDueDate = task.due_date ?? "";
      taskLabels = task.labels.join(", ");
      taskRepeatRule = task.repeat_rule;
      taskRepeatInterval = task.repeat_interval;
      taskRepeatUnit = task.repeat_unit;
      taskRescheduleFrom = task.reschedule_from;
      taskSubtasks = task.subtasks.map((subtask) => ({
        id: subtask.id,
        title: subtask.title,
        completed: subtask.completed,
      }));
      taskAttachments = task.attachments;
    }
    taskEditorDialog?.showModal();
  }

  function addSubtaskDraft() {
    taskSubtasks = [...taskSubtasks, { title: "", completed: false }];
  }

  function removeSubtaskDraft(index: number) {
    taskSubtasks = taskSubtasks.filter((_, itemIndex) => itemIndex !== index);
  }

  function selectTaskAttachments(event: Event) {
    const input = event.currentTarget as HTMLInputElement;
    pendingTaskFiles = Array.from(input.files ?? []);
  }

  async function saveTask(event: SubmitEvent) {
    event.preventDefault();
    if (savingTask) return;
    savingTask = true;
    taskEditorError = "";

    const input: TaskInput = {
      title: taskName,
      description: taskDescription,
      priority: taskPriority,
      due_date: taskDueDate || null,
      labels: taskLabels
        .split(",")
        .map((label) => label.trim())
        .filter(Boolean),
      subtasks: taskSubtasks
        .map((subtask) => ({ ...subtask, title: subtask.title.trim() }))
        .filter((subtask) => subtask.title),
      repeat_rule: taskRepeatRule,
      repeat_interval: taskRepeatInterval,
      repeat_unit: taskRepeatUnit,
      reschedule_from: taskRescheduleFrom,
    };

    try {
      let saved = editingTaskId
        ? await updateTask(editingTaskId, input)
        : await createTask(input);
      const uploaded = [];
      for (const file of pendingTaskFiles) {
        uploaded.push(await uploadTaskAttachment(saved.id, file));
      }
      if (uploaded.length) {
        saved = {
          ...saved,
          attachments: [...saved.attachments, ...uploaded],
        };
      }
      tasks = editingTaskId
        ? tasks.map((task) => (task.id === saved.id ? saved : task))
        : [...tasks, saved];
      taskEditorDialog?.close();
      showToast(editingTaskId ? "Task updated" : "Task created");
    } catch (reason: unknown) {
      taskEditorError =
        reason instanceof Error ? reason.message : "Unable to save task";
    } finally {
      savingTask = false;
    }
  }

  async function removeCurrentTask() {
    if (!editingTaskId || savingTask) return;
    if (!window.confirm("Delete this task and its attachments?")) return;
    savingTask = true;
    taskEditorError = "";
    try {
      await deleteTask(editingTaskId);
      tasks = tasks.filter((task) => task.id !== editingTaskId);
      taskEditorDialog?.close();
      showToast("Task deleted");
    } catch (reason: unknown) {
      taskEditorError =
        reason instanceof Error ? reason.message : "Unable to delete task";
    } finally {
      savingTask = false;
    }
  }

  function resetTaskArchiveView() {
    taskViewSwap.cancel();
    taskView = "active";
    taskViewTarget = "active";
    taskLabelFilter = "";
    archivedTasks = [];
    archivedTasksLoaded = false;
    loadingArchivedTasks = false;
    archivedTasksError = "";
    taskMenuId = "";
    pendingTaskDeleteId = "";
  }

  function setArchivedTaskCount(count: number) {
    if (!dashboard) return;
    dashboard = {
      ...dashboard,
      tasks,
      archived_task_count: Math.max(0, count),
    };
  }

  function closeTaskMenu({ restoreFocus = false } = {}) {
    const closingTaskId = taskMenuId;
    taskMenuId = "";
    pendingTaskDeleteId = "";
    if (restoreFocus && closingTaskId) {
      void tick().then(() => {
        document
          .getElementById(`task-actions-trigger-${closingTaskId}`)
          ?.focus();
      });
    }
  }

  async function toggleTaskMenu(taskId: string) {
    if (taskMenuId === taskId) {
      closeTaskMenu();
      return;
    }

    pendingTaskDeleteId = "";
    taskMenuId = taskId;
    await tick();
    document
      .querySelector<HTMLButtonElement>(
        `#task-actions-menu-${CSS.escape(taskId)} button:not(:disabled)`,
      )
      ?.focus();
  }

  function handleTaskMenuKeydown(event: KeyboardEvent) {
    const menu = event.currentTarget as HTMLElement;
    const items = Array.from(
      menu.querySelectorAll<HTMLButtonElement>("button:not(:disabled)"),
    );
    if (!items.length) return;

    if (event.key === "Escape") {
      event.preventDefault();
      closeTaskMenu({ restoreFocus: true });
      return;
    }

    const currentIndex = items.indexOf(
      document.activeElement as HTMLButtonElement,
    );
    let nextIndex: number;
    if (event.key === "ArrowDown") {
      nextIndex = (currentIndex + 1) % items.length;
    } else if (event.key === "ArrowUp") {
      nextIndex = (currentIndex - 1 + items.length) % items.length;
    } else if (event.key === "Home") {
      nextIndex = 0;
    } else if (event.key === "End") {
      nextIndex = items.length - 1;
    } else {
      return;
    }

    event.preventDefault();
    items[nextIndex]?.focus();
  }

  function handleWindowClick(event: MouseEvent) {
    if (!(event.target instanceof Element)) return;
    if (
      widgetContextMenu &&
      !event.target.closest("[data-widget-context-menu]")
    ) {
      closeWidgetContextMenu();
    }
    if (taskMenuId && !event.target.closest("[data-task-action-menu]")) {
      closeTaskMenu();
    }
  }

  async function loadArchivedTasks() {
    if (loadingArchivedTasks) return;
    loadingArchivedTasks = true;
    archivedTasksError = "";
    try {
      archivedTasks = await fetchArchivedTasks();
      setArchivedTaskCount(archivedTasks.length);
      archivedTasksLoaded = true;
    } catch (reason: unknown) {
      archivedTasksError =
        reason instanceof Error
          ? reason.message
          : "Unable to load archived tasks";
    } finally {
      loadingArchivedTasks = false;
    }
  }

  async function selectTaskView(view: TaskView) {
    if (view === taskViewTarget) return;
    taskViewTarget = view;
    await taskViewSwap.run({
      forward: view === "archived",
      pending:
        view === "archived" && !archivedTasksLoaded
          ? loadArchivedTasks()
          : null,
      commit: () => {
        taskView = view;
        taskLabelFilter = "";
        taskMenuId = "";
        pendingTaskDeleteId = "";
      },
    });
  }

  async function archiveTaskFromList(task: Task) {
    if (taskActionId) return;
    const previousTasks = tasks;
    const previousArchivedTaskCount = archivedTaskCount;
    taskActionId = task.id;
    taskMenuId = "";
    pendingTaskDeleteId = "";
    tasks = tasks.filter((item) => item.id !== task.id);
    setArchivedTaskCount(archivedTaskCount + 1);
    try {
      await archiveTask(task.id);
      expandedTaskIds.delete(task.id);
      if (archivedTasksLoaded) {
        archivedTasks = [
          task,
          ...archivedTasks.filter((item) => item.id !== task.id),
        ];
      }
      showToast(`Archived ${task.title}`);
    } catch (reason: unknown) {
      tasks = previousTasks;
      setArchivedTaskCount(previousArchivedTaskCount);
      showToast(
        reason instanceof Error ? reason.message : "Unable to archive task",
      );
    } finally {
      taskActionId = "";
    }
  }

  async function restoreTaskFromArchive(task: Task) {
    if (taskActionId) return;
    const previousArchivedTasks = archivedTasks;
    const previousArchivedTaskCount = archivedTaskCount;
    taskActionId = task.id;
    taskMenuId = "";
    pendingTaskDeleteId = "";
    archivedTasks = archivedTasks.filter((item) => item.id !== task.id);
    setArchivedTaskCount(archivedTaskCount - 1);
    try {
      await restoreTask(task.id);
      tasks = [...tasks.filter((item) => item.id !== task.id), task];
      expandedTaskIds.delete(task.id);
      showToast(`Restored ${task.title}`);
    } catch (reason: unknown) {
      archivedTasks = previousArchivedTasks;
      setArchivedTaskCount(previousArchivedTaskCount);
      showToast(
        reason instanceof Error ? reason.message : "Unable to restore task",
      );
    } finally {
      taskActionId = "";
    }
  }

  async function cloneTaskFromMenu(task: Task) {
    if (taskActionId) return;
    taskActionId = task.id;
    closeTaskMenu();
    try {
      const cloned = await cloneTask(task.id);
      tasks = [...tasks, cloned];
      showToast(`Cloned ${task.title} to Active`);
    } catch (reason: unknown) {
      showToast(
        reason instanceof Error ? reason.message : "Unable to clone task",
      );
    } finally {
      taskActionId = "";
    }
  }

  async function deleteArchivedTaskFromList(task: Task) {
    if (taskActionId) return;
    if (pendingTaskDeleteId !== task.id) {
      pendingTaskDeleteId = task.id;
      showToast(`Select Confirm delete to remove ${task.title}`);
      return;
    }

    const previousArchivedTasks = archivedTasks;
    const previousArchivedTaskCount = archivedTaskCount;
    taskActionId = task.id;
    taskMenuId = "";
    archivedTasks = archivedTasks.filter((item) => item.id !== task.id);
    setArchivedTaskCount(archivedTaskCount - 1);
    try {
      await deleteTask(task.id);
      expandedTaskIds.delete(task.id);
      showToast(`Deleted ${task.title}`);
    } catch (reason: unknown) {
      archivedTasks = previousArchivedTasks;
      setArchivedTaskCount(previousArchivedTaskCount);
      showToast(
        reason instanceof Error ? reason.message : "Unable to delete task",
      );
    } finally {
      taskActionId = "";
      pendingTaskDeleteId = "";
    }
  }

  async function deleteTaskFromList(task: Task) {
    if (taskActionId) return;
    if (pendingTaskDeleteId !== task.id) {
      pendingTaskDeleteId = task.id;
      showToast(`Select Confirm delete to remove ${task.title}`);
      return;
    }

    const previousTasks = tasks;
    taskActionId = task.id;
    taskMenuId = "";
    tasks = tasks.filter((item) => item.id !== task.id);
    try {
      await deleteTask(task.id);
      showToast(`Deleted ${task.title}`);
    } catch (reason: unknown) {
      tasks = previousTasks;
      showToast(
        reason instanceof Error ? reason.message : "Unable to delete task",
      );
    } finally {
      taskActionId = "";
      pendingTaskDeleteId = "";
    }
  }

  async function removeTaskAttachment(attachment: TaskAttachment) {
    if (!editingTaskId || savingTask) return;
    taskEditorError = "";
    try {
      await deleteTaskAttachment(editingTaskId, attachment.id);
      taskAttachments = taskAttachments.filter(
        (item) => item.id !== attachment.id,
      );
      tasks = tasks.map((task) =>
        task.id === editingTaskId
          ? {
              ...task,
              attachments: task.attachments.filter(
                (item) => item.id !== attachment.id,
              ),
            }
          : task,
      );
    } catch (reason: unknown) {
      taskEditorError =
        reason instanceof Error
          ? reason.message
          : "Unable to remove attachment";
    }
  }

  function downloadTaskAttachment(attachment: TaskAttachment) {
    if (!editingTaskId) return;
    const link = document.createElement("a");
    link.href = taskAttachmentUrl(editingTaskId, attachment.id);
    link.download = attachment.file_name;
    link.click();
  }

  function openWidgetLibrary() {
    widgetInfoKind = "";
    widgetLibraryDialog?.showModal();
  }

  function openDashboardTemplates() {
    dashboardTemplateError = "";
    closeWidgetContextMenu();
    dashboardTemplateDialog?.showModal();
  }

  async function applySelectedDashboardTemplate() {
    if (applyingDashboardTemplate || savingLayout) return;
    applyingDashboardTemplate = true;
    dashboardTemplateError = "";
    try {
      const next = normalizeWidgetLayout(
        await applyDashboardTemplate(selectedDashboardTemplate.id),
      );
      for (const grid of gridInstances.values()) {
        for (const element of [...grid.getGridItems()]) {
          grid.removeWidget(element, false, false);
        }
      }
      widgets = next;
      await synchronizeGridFromState();
      dashboardTemplateDialog?.close();
      showToast(`${selectedDashboardTemplate.title} applied`);
    } catch (reason: unknown) {
      dashboardTemplateError =
        reason instanceof Error
          ? reason.message
          : "Unable to apply dashboard template";
    } finally {
      applyingDashboardTemplate = false;
    }
  }

  function selectedWidgetMode(item: WidgetCatalogItem) {
    return widgetModeSelections.get(item.kind) ?? item.defaultMode;
  }

  function selectWidgetMode(kind: WidgetKind, size: WidgetSize) {
    widgetModeSelections.set(kind, size);
  }

  function toggleWidgetInfo(kind: WidgetKind) {
    widgetInfoKind = widgetInfoKind === kind ? "" : kind;
  }

  async function openBookmarkManager() {
    bookmarkError = "";
    pendingBookmarkDeleteId = "";
    bookmarkDialog?.showModal();
    await tick();
    bookmarkTitleInput?.focus();
  }

  function resetBookmarkManager() {
    bookmarkTitle = "";
    bookmarkUrl = "";
    bookmarkError = "";
    pendingBookmarkDeleteId = "";
  }

  async function saveBookmark(event: SubmitEvent) {
    event.preventDefault();
    if (savingBookmark || bookmarks.length >= 32) return;
    savingBookmark = true;
    bookmarkError = "";
    try {
      const created = await createBookmark({
        title: bookmarkTitle,
        url: bookmarkUrl,
      });
      bookmarks = [...bookmarks, created].sort(
        (left, right) =>
          left.title.localeCompare(right.title, undefined, {
            sensitivity: "base",
          }) || left.created_at.localeCompare(right.created_at),
      );
      bookmarkTitle = "";
      bookmarkUrl = "";
      await tick();
      bookmarkTitleInput?.focus();
      showToast(`Saved ${created.title}`);
    } catch (reason: unknown) {
      bookmarkError =
        reason instanceof Error ? reason.message : "Unable to save bookmark";
    } finally {
      savingBookmark = false;
    }
  }

  async function removeBookmark(bookmark: Bookmark) {
    if (deletingBookmarkId) return;
    if (pendingBookmarkDeleteId !== bookmark.id) {
      pendingBookmarkDeleteId = bookmark.id;
      return;
    }
    deletingBookmarkId = bookmark.id;
    bookmarkError = "";
    try {
      await deleteBookmark(bookmark.id);
      bookmarks = bookmarks.filter((item) => item.id !== bookmark.id);
      pendingBookmarkDeleteId = "";
      showToast(`Removed ${bookmark.title}`);
    } catch (reason: unknown) {
      bookmarkError =
        reason instanceof Error ? reason.message : "Unable to remove bookmark";
    } finally {
      deletingBookmarkId = "";
    }
  }

  function bookmarkHost(value: string) {
    try {
      return new URL(value).hostname.replace(/^www\./, "");
    } catch {
      return value;
    }
  }

  function hideBrokenBookmarkFavicon(event: Event) {
    (event.currentTarget as HTMLImageElement).hidden = true;
  }

  async function toggleLayoutEditing() {
    if (draggedWidgetId || savingLayout) return;
    layoutEditing = !layoutEditing;
    if (!layoutEditing) closeWidgetContextMenu();
    if (layoutEditing) await tick();
    for (const grid of gridInstances.values()) {
      grid.enableMove(layoutEditing);
      grid.enableResize(layoutEditing);
    }
    showToast(
      layoutEditing
        ? "Drag widgets to move; right-click for actions"
        : "Layout saved",
    );
  }

  function dashboardWidgets() {
    return widgets
      .filter((widget) => !retiredDashboardWidgetKinds.has(widget.kind))
      .sort(
        (a, b) =>
          a.grid_y - b.grid_y || a.grid_x - b.grid_x || a.position - b.position,
      );
  }

  function normalizeWidgetLayout(items: DashboardWidget[]) {
    return items
      .sort(
        (a, b) =>
          a.grid_y - b.grid_y || a.grid_x - b.grid_x || a.position - b.position,
      )
      .map((widget, position) => ({ ...widget, position }));
  }

  function widgetSizeForWidth(width: number): WidgetSize {
    if (width <= 4) return "compact";
    if (width <= 6) return "standard";
    if (width <= 9) return "wide";
    return "full";
  }

  function gridAttributes(widget: DashboardWidget) {
    return {
      "gs-id": widget.id,
      "gs-x": widget.grid_x,
      "gs-y": widget.grid_y,
      "gs-w": widget.grid_w,
      "gs-h": widget.grid_h,
      "gs-min-h": widgetMinimumRows[widget.kind] ?? 2,
    };
  }

  function gridCoordinates(grid: GridStack, element: GridItemHTMLElement) {
    const node = element.gridstackNode;
    if (!node) return null;
    const columns = grid.getColumn();
    const ratio = 12 / columns;
    const grid_w = Math.max(1, Math.min(12, Math.round((node.w ?? 1) * ratio)));
    const grid_x = Math.max(
      0,
      Math.min(12 - grid_w, Math.round((node.x ?? 0) * ratio)),
    );
    return {
      grid_x,
      grid_y: Math.max(0, node.y ?? 0),
      grid_w,
      grid_h: Math.max(1, node.h ?? 1),
    };
  }

  function layoutFromGrid() {
    const next = widgets.map((widget) => ({ ...widget }));
    for (const grid of gridInstances.values()) {
      for (const element of grid.getGridItems()) {
        const id = element.dataset.widgetId;
        const coordinates = gridCoordinates(grid, element);
        const index = next.findIndex((widget) => widget.id === id);
        if (index < 0 || !coordinates) continue;
        next[index] = {
          ...next[index],
          ...coordinates,
          size: widgetSizeForWidth(coordinates.grid_w),
        };
      }
    }
    return normalizeWidgetLayout(next);
  }

  async function synchronizeGridFromState() {
    await tick();
    for (const grid of gridInstances.values()) {
      const gridElement = grid.el;
      for (const widget of dashboardWidgets()) {
        const element = gridElement.querySelector<GridItemHTMLElement>(
          `[data-widget-id="${widget.id}"]`,
        );
        if (!element) continue;
        if (!element.gridstackNode) grid.makeWidget(element);
        grid.update(element, {
          x: widget.grid_x,
          y: widget.grid_y,
          w: widget.grid_w,
          h: widget.grid_h,
          minH: widgetMinimumRows[widget.kind] ?? 2,
        });
      }
      grid.enableMove(layoutEditing);
      grid.enableResize(layoutEditing);
    }
  }

  async function persistWidgetLayout(
    next: DashboardWidget[],
    previous: DashboardWidget[],
  ) {
    if (savingLayout) return;
    widgets = next;
    savingLayout = true;
    try {
      widgets = await updateDashboardWidgetLayout(
        next.map(
          ({
            id,
            workspace,
            position,
            size,
            grid_x,
            grid_y,
            grid_w,
            grid_h,
          }) => ({
            id,
            workspace,
            position,
            size,
            grid_x,
            grid_y,
            grid_w,
            grid_h,
          }),
        ),
      );
    } catch (reason: unknown) {
      widgets = previous;
      await synchronizeGridFromState();
      showToast(
        reason instanceof Error
          ? reason.message
          : "Widget layout was not saved",
      );
    } finally {
      savingLayout = false;
    }
  }

  function layoutsMatch(first: DashboardWidget[], second: DashboardWidget[]) {
    return first.every((widget) => {
      const candidate = second.find((item) => item.id === widget.id);
      return (
        candidate?.workspace === widget.workspace &&
        candidate.position === widget.position &&
        candidate.size === widget.size &&
        candidate.grid_x === widget.grid_x &&
        candidate.grid_y === widget.grid_y &&
        candidate.grid_w === widget.grid_w &&
        candidate.grid_h === widget.grid_h
      );
    });
  }

  function startGridDrag(element: GridItemHTMLElement) {
    if (!layoutEditing || savingLayout) return;
    closeWidgetContextMenu();
    draggedWidgetId = element.dataset.widgetId ?? "";
    dragSnapshot = widgets.map((item) => ({ ...item }));
  }

  function finishGridInteraction() {
    if (!draggedWidgetId) return;

    const previous = dragSnapshot.map((item) => ({ ...item }));
    const next = layoutFromGrid();
    widgets = next;
    if (!layoutsMatch(next, previous)) void persistWidgetLayout(next, previous);

    draggedWidgetId = "";
    dragSnapshot = [];
  }

  function finishGridResize() {
    const previous = widgets.map((item) => ({ ...item }));
    const next = layoutFromGrid();
    widgets = next;
    if (!layoutsMatch(next, previous)) void persistWidgetLayout(next, previous);
  }

  function gridAttachment(workspace: number) {
    return (node: HTMLElement) => {
      const grid = GridStack.init(
        {
          column: 12,
          columnOpts: {
            breakpoints: [
              { w: 720, c: 1, layout: "list" },
              { w: 1040, c: 6, layout: "moveScale" },
            ],
            layout: "moveScale",
          },
          cellHeight: 76,
          margin: 8,
          animate: true,
          float: false,
          disableDrag: true,
          disableResize: true,
          handle: ".widget-drag-surface",
          draggable: {
            handle: ".widget-drag-surface",
            appendTo: "body",
            helper: "clone",
            scroll: true,
          },
          resizable: { handles: "e,se,s,sw,w" },
        },
        node,
      );
      if (!grid)
        throw new Error("GridStack could not initialize this workspace");
      gridInstances.set(workspace, grid);
      grid.on("dragstart", (_event, element) => startGridDrag(element));
      grid.on("dragstop", finishGridInteraction);
      grid.on("resizestop", finishGridResize);
      return () => {
        grid.offAll();
        grid.destroy(false);
        gridInstances.delete(workspace);
      };
    };
  }

  async function addWidget(kind: WidgetKind, size: WidgetSize) {
    if (addingWidgetKind || savingLayout) return;
    addingWidgetKind = kind;
    try {
      const widget = await createDashboardWidget({
        kind,
        workspace: 0,
        size,
      });
      widgets = normalizeWidgetLayout([...widgets, widget]);
      await synchronizeGridFromState();
      widgetLibraryDialog?.close();
      if (kind === "image-frame" || kind === "music-visualizer") {
        await tick();
        widgetSettingsTarget = widget;
      }
      showToast(
        `${widgetCatalog.find((item) => item.kind === kind)?.title ?? "Widget"} added`,
      );
    } catch (reason: unknown) {
      showToast(
        reason instanceof Error ? reason.message : "Unable to add widget",
      );
    } finally {
      addingWidgetKind = "";
    }
  }

  async function openWidgetContextMenu(
    widget: DashboardWidget,
    title: string,
    x: number,
    y: number,
  ) {
    if (!layoutEditing || savingLayout) return;
    const inset = 12;
    const width = 208;
    const height = 140;
    widgetContextMenu = {
      widget,
      title,
      x: Math.max(inset, Math.min(x, window.innerWidth - width - inset)),
      y: Math.max(inset, Math.min(y, window.innerHeight - height - inset)),
    };
    await tick();
    widgetContextMenuButton?.focus();
  }

  function closeWidgetContextMenu() {
    widgetContextMenu = null;
    widgetContextMenuButton = undefined;
  }

  function registerWidgetEditor(widgetId: string, editor?: () => void) {
    if (editor) widgetEditors.set(widgetId, editor);
    else widgetEditors.delete(widgetId);
  }

  function editWidget(widget: DashboardWidget) {
    const editor = widgetEditors.get(widget.id);
    closeWidgetContextMenu();
    if (editor) {
      editor();
      return;
    }
    widgetSettingsTarget = widget;
  }

  async function removeWidget(widget: DashboardWidget) {
    if (savingLayout) return;
    closeWidgetContextMenu();
    const previous = widgets.map((item) => ({ ...item }));
    const grid = gridInstances.get(0);
    const element = grid?.el.querySelector<GridItemHTMLElement>(
      `[data-widget-id="${widget.id}"]`,
    );
    if (grid && element) grid.removeWidget(element, false, false);
    widgets = normalizeWidgetLayout(
      widgets.filter((item) => item.id !== widget.id),
    );
    try {
      await deleteDashboardWidget(widget.id);
      showToast("Widget removed");
    } catch (reason: unknown) {
      widgets = previous;
      await synchronizeGridFromState();
      showToast(
        reason instanceof Error ? reason.message : "Unable to remove widget",
      );
    }
  }

  function updateWidgetInstance(updated: DashboardWidget) {
    widgets = widgets.map((widget) =>
      widget.id === updated.id ? updated : widget,
    );
  }

  function setAuthMode(mode: AuthMode) {
    if (
      (mode === "login" && !authConfig.password_login_enabled) ||
      (mode === "register" && !authConfig.password_registration_enabled)
    ) {
      return;
    }
    authMode = mode;
    authError = "";
  }

  async function authenticate(event: SubmitEvent) {
    event.preventDefault();
    if (authenticating) return;

    authenticating = true;
    initialLoadingPending = false;
    loadingScreenReady = false;
    welcomeAnimationReady = false;
    authError = "";
    try {
      if (authMode === "register") {
        await registerAccount({
          email: authEmail,
          password: authPassword,
          display_name: authDisplayName,
        });
      } else {
        await loginAccount({ email: authEmail, password: authPassword });
      }
      refreshPrivateWallpaperRevisions();
      setLoadingWelcomeName();
      welcomeLeaving = false;
      loadingScreenReady = true;
      await tick();
      const loadingScreen = runWelcomeAnimation();
      const [nextDashboard] = await Promise.all([
        fetchDashboard(),
        loadingScreen,
      ]);
      dashboard = nextDashboard;
      clearDashboardCalendarState();
      void loadDashboardCalendar();
      resetTaskArchiveView();
      hasLoadedAdministration = false;
      managedUsers = [];
      hasLoadedSessions = false;
      accountSessions = [];
      avatarRevision = Date.now();
      avatarAvailable = true;
      authPassword = "";
      activePage = { kind: "builtin", id: "dashboard" };
      localStorage.setItem("pandan-active-section", "builtin:dashboard");
      await finishLoadingScreen();
    } catch (reason: unknown) {
      authError =
        reason instanceof Error ? reason.message : "Unable to continue";
    } finally {
      loadingScreenReady = false;
      authenticating = false;
      welcomeLeaving = false;
      welcomeAnimationReady = false;
    }
  }

  async function completeSetup(event: SubmitEvent) {
    event.preventDefault();
    if (authenticating) return;

    authenticating = true;
    initialLoadingPending = false;
    loadingScreenReady = false;
    welcomeAnimationReady = false;
    authError = "";
    try {
      await createAdministrator({
        email: authEmail,
        password: authPassword,
        display_name: authDisplayName,
      });
      refreshPrivateWallpaperRevisions();
      setLoadingWelcomeName();
      welcomeLeaving = false;
      loadingScreenReady = true;
      await tick();
      const loadingScreen = runWelcomeAnimation();
      const [nextDashboard] = await Promise.all([
        fetchDashboard(),
        loadingScreen,
      ]);
      dashboard = nextDashboard;
      clearDashboardCalendarState();
      void loadDashboardCalendar();
      resetTaskArchiveView();
      hasLoadedAdministration = false;
      managedUsers = [];
      hasLoadedSessions = false;
      accountSessions = [];
      avatarRevision = Date.now();
      avatarAvailable = true;
      setupRequired = false;
      authPassword = "";
      activePage = { kind: "builtin", id: "dashboard" };
      localStorage.setItem("pandan-active-section", "builtin:dashboard");
      await finishLoadingScreen();
    } catch (reason: unknown) {
      authError =
        reason instanceof Error ? reason.message : "Unable to complete setup";
    } finally {
      loadingScreenReady = false;
      authenticating = false;
      welcomeLeaving = false;
      welcomeAnimationReady = false;
    }
  }

  function openSettings(category: SettingsCategory = "preferences") {
    if (!dashboard) return;
    sidebarOpen = false;
    clearUserSettingsDrafts();
    settingsDisplayName = dashboard.settings.display_name;
    settingsLocation = dashboard.settings.location;
    settingsTimezone = dashboard.settings.timezone;
    settingsCalendarWeekStart = dashboard.settings.calendar_week_start;
    settingsTemperatureUnit = dashboard.settings.temperature_unit;
    settingsLinesDefaultVisibility =
      dashboard.settings.lines_default_visibility;
    settingsHighlightColor = dashboard.appearance.highlight_color as HexColor;
    settingsError = "";
    destructiveError = "";
    pendingContentDeletion = null;
    settingsCategory = category;
    openProductPage("settings");
    if (category === "sessions") {
      void loadSessions();
    }
    if (
      dashboard.user.role === "administrator" &&
      (category === "instance-settings" ||
        category === "network-settings" ||
        category === "user-management")
    ) {
      void loadAdministration();
    }
  }

  function selectSettingsCategory(category: SettingsCategory) {
    if (
      settingsGroups
        .find((group) => group.administratorOnly)
        ?.items.some((item) => item.id === category) &&
      dashboard?.user.role !== "administrator"
    ) {
      return;
    }
    settingsCategory = category;
    settingsError = "";
    adminError = "";
    destructiveError = "";
    pendingContentDeletion = null;
    if (category === "sessions") {
      void loadSessions();
    }
    if (
      category === "instance-settings" ||
      category === "network-settings" ||
      category === "user-management"
    ) {
      void loadAdministration();
    }
  }

  function applyEmbeddedPages(pages: EmbeddedPagesResponse) {
    if (!dashboard) return;
    dashboard = { ...dashboard, embedded_pages: pages };
  }

  function applyMainAppearance(appearance: UserAppearance) {
    if (!dashboard) return;
    dashboard = { ...dashboard, appearance };
  }

  function applyLoginAppearance(appearance: LoginAppearance) {
    authConfig = {
      ...authConfig,
      login_background_blur: appearance.background_blur,
      login_background_brightness: appearance.background_brightness,
      login_background_contrast: appearance.background_contrast,
      login_background_saturation: appearance.background_saturation,
    };
  }

  function applyInstanceBranding(branding: InstanceBranding) {
    authConfig = { ...authConfig, ...branding };
  }

  function refreshSettingsWallpaper(
    slot: Extract<WallpaperSlot, "welcome" | "login">,
    hasCustom: boolean,
  ) {
    wallpaperRevisions[slot] = Date.now();
    if (!dashboard) return;
    dashboard = {
      ...dashboard,
      appearance: {
        ...dashboard.appearance,
        ...(slot === "welcome"
          ? { has_welcome_wallpaper: hasCustom }
          : { has_login_wallpaper: hasCustom }),
      },
    };
  }

  function handleEmbeddedPageDeleted(pageId: string) {
    if (activePage.kind === "embedded" && activePage.id === pageId) {
      openProductPage("dashboard");
    }
  }

  function applySidebarSettings(settings: UserSettings) {
    if (!dashboard) return;
    dashboard = { ...dashboard, settings };
  }

  function avatarUrl() {
    return `/api/settings/avatar?v=${avatarRevision}`;
  }

  function avatarPreviewSource() {
    if (avatarReset) return "";
    return avatarPreview || (avatarAvailable ? avatarUrl() : "");
  }

  function clearAvatarDraft() {
    if (avatarPreview.startsWith("blob:")) {
      URL.revokeObjectURL(avatarPreview);
    }
    avatarFile = null;
    avatarPreview = "";
    avatarReset = false;
  }

  function selectAvatar(event: Event) {
    const input = event.currentTarget as HTMLInputElement;
    const file = input.files?.[0];
    if (!file) return;
    if (
      !["image/jpeg", "image/png", "image/webp", "image/avif"].includes(
        file.type,
      )
    ) {
      settingsError = "Choose a JPEG, PNG, WebP, or AVIF image.";
      input.value = "";
      return;
    }
    if (file.size > 10 * 1024 * 1024) {
      settingsError = "Avatar images must be 10 MB or smaller.";
      input.value = "";
      return;
    }
    if (avatarPreview.startsWith("blob:")) {
      URL.revokeObjectURL(avatarPreview);
    }
    avatarFile = file;
    avatarPreview = URL.createObjectURL(file);
    avatarReset = false;
    settingsError = "";
  }

  function resetAvatar() {
    if (avatarPreview.startsWith("blob:")) {
      URL.revokeObjectURL(avatarPreview);
    }
    avatarFile = null;
    avatarPreview = "";
    avatarReset = true;
    settingsError = "";
  }

  function wallpaperEndpoint(slot: WallpaperSlot) {
    return slot === "login"
      ? "/api/appearance/login-wallpaper"
      : `/api/settings/wallpapers/${slot}`;
  }

  function wallpaperSource(slot: WallpaperSlot) {
    return `${wallpaperEndpoint(slot)}?v=${wallpaperRevisions[slot]}`;
  }

  function wallpaperBackground(slot: WallpaperSlot) {
    return `url("${wallpaperSource(slot)}"), url("/wired-terminal-wallpaper.png")`;
  }

  function clearUserSettingsDrafts() {
    clearAvatarDraft();
  }

  async function removeContentArea(action: {
    scope: UserContentScope;
    title: string;
  }) {
    if (deletingContentScope) return;
    if (pendingContentDeletion !== action.scope) {
      pendingContentDeletion = action.scope;
      destructiveError = "";
      return;
    }
    deletingContentScope = action.scope;
    destructiveError = "";
    try {
      const result = await deleteUserContent(action.scope);
      if (action.scope === "tasks" && dashboard) {
        dashboard = {
          ...dashboard,
          tasks: [],
          archived_task_count: 0,
          recent_task_completions: [],
        };
        resetTaskArchiveView();
      }
      if (activeSection === action.scope) {
        openProductPage("dashboard");
      }
      pendingContentDeletion = null;
      showToast(
        result.deleted === 1
          ? `Deleted 1 record from ${action.title.toLowerCase()}`
          : `Deleted ${result.deleted} records from ${action.title.toLowerCase()}`,
      );
    } catch (reason: unknown) {
      destructiveError =
        reason instanceof Error
          ? reason.message
          : `Unable to delete ${action.title.toLowerCase()}`;
    } finally {
      deletingContentScope = null;
    }
  }

  async function savePreferences(event: SubmitEvent) {
    event.preventDefault();
    if (!dashboard || savingSettings) return;

    savingSettings = true;
    settingsError = "";
    try {
      const [settings, appearance] = await Promise.all([
        updateUserSettings({
          display_name: dashboard.settings.display_name,
          location: settingsLocation,
          timezone: settingsTimezone,
          calendar_week_start: settingsCalendarWeekStart,
          temperature_unit: settingsTemperatureUnit,
          lines_default_visibility: settingsLinesDefaultVisibility,
        }),
        updateHighlightColor(settingsHighlightColor),
      ]);
      dashboard = { ...dashboard, settings, appearance };
      showToast("Preferences saved");
    } catch (reason: unknown) {
      settingsError =
        reason instanceof Error ? reason.message : "Unable to save preferences";
    } finally {
      savingSettings = false;
    }
  }

  async function saveUserSettings(event: SubmitEvent) {
    event.preventDefault();
    if (!dashboard || savingSettings) return;

    savingSettings = true;
    settingsError = "";
    try {
      if (avatarFile) {
        await updateAvatar(avatarFile);
        avatarRevision = Date.now();
        avatarAvailable = true;
      } else if (avatarReset) {
        await deleteAvatar();
        avatarRevision = Date.now();
        avatarAvailable = false;
      }
      const settings = await updateUserSettings({
        display_name: settingsDisplayName,
        location: dashboard.settings.location,
        timezone: dashboard.settings.timezone,
        temperature_unit: dashboard.settings.temperature_unit,
        lines_default_visibility: dashboard.settings.lines_default_visibility,
      });
      dashboard = { ...dashboard, settings };
      clearUserSettingsDrafts();
      showToast("User settings saved");
    } catch (reason: unknown) {
      settingsError =
        reason instanceof Error
          ? reason.message
          : "Unable to save user settings";
    } finally {
      savingSettings = false;
    }
  }

  async function loadAdministration() {
    if (dashboard?.user.role !== "administrator") return;
    if (loadingUsers || hasLoadedAdministration) return;
    adminError = "";
    pendingRemovalId = "";
    passwordLoginEnabled = authConfig.password_login_enabled;
    passwordRegistrationEnabled = authConfig.password_registration_enabled;
    oidcRegistrationEnabled = authConfig.oidc_registration_enabled;
    loadingUsers = true;
    try {
      const [users, authentication] = await Promise.all([
        fetchManagedUsers(),
        fetchAuthenticationSettings(),
      ]);
      managedUsers = users;
      applyAuthenticationConfig(authentication);
      hasLoadedAdministration = true;
    } catch (reason: unknown) {
      adminError =
        reason instanceof Error ? reason.message : "Unable to load users";
    } finally {
      loadingUsers = false;
    }
  }

  async function loadSessions() {
    if (loadingSessions || hasLoadedSessions) return;
    loadingSessions = true;
    sessionsError = "";
    try {
      accountSessions = await fetchBrowserSessions();
      hasLoadedSessions = true;
    } catch (reason: unknown) {
      sessionsError =
        reason instanceof Error ? reason.message : "Unable to load sessions";
    } finally {
      loadingSessions = false;
    }
  }

  function applyAuthenticationConfig(config: AuthenticationConfig) {
    authConfig = config;
    passwordLoginEnabled = config.password_login_enabled;
    passwordRegistrationEnabled = config.password_registration_enabled;
    oidcRegistrationEnabled = config.oidc_registration_enabled;
    if (!config.password_login_enabled && authMode === "login") {
      authMode = config.password_registration_enabled ? "register" : "login";
    } else if (
      !config.password_registration_enabled &&
      authMode === "register"
    ) {
      authMode = "login";
    }
  }

  async function saveAuthenticationSettings() {
    if (loadingUsers || savingAuthenticationSettings) return;
    savingAuthenticationSettings = true;
    adminError = "";
    try {
      const updated = await updateAuthenticationSettings({
        password_login_enabled: passwordLoginEnabled,
        password_registration_enabled: passwordRegistrationEnabled,
        oidc_registration_enabled: oidcRegistrationEnabled,
      });
      applyAuthenticationConfig(updated);
      showToast("Authentication settings saved");
    } catch (reason: unknown) {
      adminError =
        reason instanceof Error
          ? reason.message
          : "Unable to save authentication settings";
    } finally {
      savingAuthenticationSettings = false;
    }
  }

  function handleRoleChange(event: Event, user: ManagedUser) {
    const role = (event.currentTarget as HTMLSelectElement)
      .value as ManagedUser["role"];
    void changeManagedUserRole(user, role);
  }

  async function changeManagedUserRole(
    user: ManagedUser,
    role: ManagedUser["role"],
  ) {
    if (user.role === role || mutatingUserId) return;
    mutatingUserId = user.id;
    adminError = "";
    try {
      const updated = await updateManagedUserRole(user.id, role);
      managedUsers = managedUsers.map((candidate) =>
        candidate.id === updated.id ? updated : candidate,
      );
      showToast(
        `${updated.display_name} is now ${role === "administrator" ? "an administrator" : "a member"}`,
      );
    } catch (reason: unknown) {
      adminError =
        reason instanceof Error ? reason.message : "Unable to update role";
    } finally {
      mutatingUserId = "";
    }
  }

  async function removeManagedUser(user: ManagedUser) {
    if (user.id === dashboard?.user.id || mutatingUserId) return;

    mutatingUserId = user.id;
    adminError = "";
    try {
      await deleteManagedUser(user.id);
      managedUsers = managedUsers.filter(
        (candidate) => candidate.id !== user.id,
      );
      pendingRemovalId = "";
      showToast(`${user.display_name} was removed`);
    } catch (reason: unknown) {
      adminError =
        reason instanceof Error ? reason.message : "Unable to remove user";
    } finally {
      mutatingUserId = "";
    }
  }

  function memberInitials(user: ManagedUser) {
    return user.display_name
      .split(/\s+/)
      .slice(0, 2)
      .map((part) => part[0]?.toUpperCase())
      .join("");
  }

  function memberSince(createdAt: string) {
    return new Intl.DateTimeFormat("en", {
      month: "short",
      year: "numeric",
    }).format(new Date(createdAt));
  }

  function lastLogin(lastLoginAt: string | null) {
    if (!lastLoginAt) return "Never";
    const date = new Date(lastLoginAt);
    if (Number.isNaN(date.getTime())) return "Unknown";
    return new Intl.DateTimeFormat("en", {
      dateStyle: "medium",
      timeStyle: "short",
    }).format(date);
  }

  function clearSignedInSession() {
    dashboard = null;
    clearDashboardCalendarState();
    resetTaskArchiveView();
    hasLoadedAdministration = false;
    managedUsers = [];
    hasLoadedSessions = false;
    accountSessions = [];
    endingSessionId = "";
    sessionsError = "";
    clearAvatarDraft();
    avatarAvailable = true;
    avatarRevision = Date.now();
    activePage = { kind: "builtin", id: "dashboard" };
    localStorage.setItem("pandan-active-section", "builtin:dashboard");
    welcomeLeaving = false;
    authPassword = "";
    authError = "";
  }

  async function signOut() {
    try {
      await logoutAccount();
      clearSignedInSession();
    } catch (reason: unknown) {
      showToast(
        reason instanceof Error ? reason.message : "Unable to sign out",
      );
    }
  }

  async function endBrowserSession(session: BrowserSession) {
    if (endingSessionId) return;
    endingSessionId = session.id;
    sessionsError = "";
    try {
      await forceSignOutSession(session.id);
      if (session.is_current) {
        clearSignedInSession();
        return;
      }
      accountSessions = accountSessions.filter(
        (candidate) => candidate.id !== session.id,
      );
      showToast("Session forced to sign out");
    } catch (reason: unknown) {
      sessionsError =
        reason instanceof Error ? reason.message : "Unable to end session";
    } finally {
      endingSessionId = "";
    }
  }

  function runCommand(item: CommandItem | undefined) {
    if (!item) return;
    commandDialog?.close();
    item.run();
  }

  function handleKeydown(event: KeyboardEvent) {
    if (focusDialog?.open) return;
    const target = event.target as HTMLElement;
    const isTyping =
      target instanceof HTMLInputElement ||
      target instanceof HTMLTextAreaElement;

    if (event.key === "Escape" && widgetContextMenu) {
      event.preventDefault();
      closeWidgetContextMenu();
      return;
    }

    if (event.key === "Escape" && mobileNavigation.current && sidebarOpen) {
      event.preventDefault();
      sidebarOpen = false;
      return;
    }

    if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
      event.preventDefault();
      openCommand();
      return;
    }
    if (event.key === "/" && !isTyping) {
      event.preventDefault();
      openCommand();
      return;
    }
    if (
      /^[0-9]$/.test(event.key) &&
      !commandDialog?.open &&
      !isTyping &&
      !layoutEditing
    ) {
      const page = productPages.find(
        (candidate) => candidate.code === event.key.padStart(2, "0"),
      );
      if (page) openProductPage(page.id);
    }
  }

  async function applyTaskCompletion(
    task: Task,
    completed: boolean,
    completionDate?: string,
  ) {
    if (taskActionId) return;
    pendingTaskDeleteId = "";
    taskActionId = task.id;
    try {
      const updated = await setTaskCompleted(
        task.id,
        completed,
        completionDate,
      );
      tasks = tasks.map((item) => (item.id === task.id ? updated : item));
      try {
        await refreshTaskCompletions();
      } catch {
        // The successful task update remains authoritative; the rail refreshes on reload.
      }
      return updated;
    } finally {
      taskActionId = "";
    }
  }

  async function refreshTaskCompletions() {
    const completions = await fetchTaskCompletions();
    if (!dashboard) return;
    dashboard = {
      ...dashboard,
      tasks,
      recent_task_completions: completions,
    };
  }

  async function toggleTask(task: Task) {
    try {
      const completing = !task.completed;
      const updated = await applyTaskCompletion(
        task,
        completing,
        completing ? taskCurrentDate() : undefined,
      );
      if (!updated) return;
      showToast(
        completing && task.repeat_rule !== "none"
          ? `Task checked · next due ${updated.due_date ? formatTaskDate(updated.due_date) : "not set"}`
          : completing
            ? "Task checked"
            : "Task reopened",
      );
    } catch (reason: unknown) {
      showToast(
        reason instanceof Error ? reason.message : "Task update failed",
      );
    }
  }

  async function saveTaskCompletion(event: SubmitEvent) {
    event.preventDefault();
    if (!taskCompletionTarget || savingTaskCompletion) return;
    savingTaskCompletion = true;
    taskCompletionError = "";
    try {
      const target = taskCompletionTarget;
      const updated = await applyTaskCompletion(
        target,
        true,
        taskCompletionDate,
      );
      if (!updated) return;
      taskCompletionDialog?.close();
      showToast(
        target.repeat_rule !== "none"
          ? `Task checked · next due ${updated.due_date ? formatTaskDate(updated.due_date) : "not set"}`
          : target.completed
            ? "Completion date updated"
            : "Task checked",
      );
    } catch (reason: unknown) {
      taskCompletionError =
        reason instanceof Error ? reason.message : "Task update failed";
    } finally {
      savingTaskCompletion = false;
    }
  }

  function toggleTaskDetails(taskId: string) {
    pendingTaskDeleteId = "";
    if (expandedTaskIds.has(taskId)) {
      expandedTaskIds.delete(taskId);
    } else {
      expandedTaskIds.add(taskId);
    }
  }

  async function toggleSubtask(task: Task, subtaskId: string) {
    const actionId = `${task.id}:${subtaskId}`;
    if (subtaskActionId) return;
    pendingTaskDeleteId = "";
    subtaskActionId = actionId;
    const optimistic = {
      ...task,
      subtasks: task.subtasks.map((subtask) =>
        subtask.id === subtaskId
          ? { ...subtask, completed: !subtask.completed }
          : subtask,
      ),
    };
    tasks = tasks.map((item) => (item.id === task.id ? optimistic : item));

    try {
      const updated = await updateTask(task.id, {
        subtasks: optimistic.subtasks.map(({ id, title, completed }) => ({
          id,
          title,
          completed,
        })),
      });
      tasks = tasks.map((item) => (item.id === task.id ? updated : item));
    } catch (reason: unknown) {
      tasks = tasks.map((item) => (item.id === task.id ? task : item));
      showToast(
        reason instanceof Error ? reason.message : "Subtask update failed",
      );
    } finally {
      subtaskActionId = "";
    }
  }

  async function addTask(title: string) {
    try {
      const task = await createTask(title);
      tasks = [...tasks, task];
      showToast("Task added");
    } catch (reason: unknown) {
      showToast(
        reason instanceof Error ? reason.message : "Task creation failed",
      );
      throw reason;
    }
  }

  async function clearCompleted() {
    const previousTasks = tasks;
    tasks = tasks.filter((task) => !task.completed);
    try {
      const { deleted } = await clearCompletedTasks();
      showToast(
        `${deleted} completed ${deleted === 1 ? "task" : "tasks"} cleared`,
      );
    } catch (reason: unknown) {
      tasks = previousTasks;
      showToast(
        reason instanceof Error ? reason.message : "Unable to clear tasks",
      );
    }
  }

  function taskPriorityLabel(priority: Task["priority"]) {
    return priority.toUpperCase();
  }

  function taskPriorityLevel(priority: Task["priority"]) {
    return (
      {
        p1: 5,
        p2: 4,
        p3: 3,
        p4: 2,
        none: 3,
      } as const
    )[priority];
  }

  function taskRepeatLabel(task: Task) {
    if (task.repeat_rule === "none") return "";
    if (task.repeat_rule !== "custom") return task.repeat_rule;
    return `every ${task.repeat_interval} ${task.repeat_unit}`;
  }

  function formatTaskDate(value: string) {
    return new Intl.DateTimeFormat(undefined, {
      month: "short",
      day: "numeric",
      year: "numeric",
    }).format(new Date(`${value}T12:00:00`));
  }

  function taskCompletionDateLabel(value: string) {
    const daysAway = taskDayDistance(value, currentTime, dashboardTimezone);
    if (daysAway === 0) return "Today";
    if (daysAway === -1) return "Yesterday";
    return formatTaskDate(value);
  }

  function taskDueLabel(task: Task) {
    if (task.completed || !task.due_date) return "";
    const distance = taskDueDistance(
      task.due_date,
      currentTime,
      dashboardTimezone,
    );
    if (distance.days === 0) return "Due today";
    const unit = `${distance.unit}${distance.value === 1 ? "" : "s"}`;
    return distance.days < 0
      ? `${distance.value} ${unit} overdue`
      : `Due in ${distance.value} ${unit}`;
  }
</script>

<!--
  The document title, description, and link preview tags live in `app.html` so
  crawlers see them without running the application. Setting them here as well
  would append a second `<title>` to the head, and the browser honours the first.
-->
<svelte:window
  onkeydown={handleKeydown}
  onclick={handleWindowClick}
  onresize={closeWidgetContextMenu}
/>

{#if loadingOverlayVisible}
  <div
    class={[
      "welcome-overlay",
      "loading-welcome-overlay",
      welcomeAnimationReady && "is-animation-ready",
      welcomeLeaving && "is-leaving",
    ]}
    style:--welcome-background={wallpaperBackground("welcome")}
    role="status"
    aria-live="polite"
    data-od-id="account-loading-screen"
  >
    <div class="welcome-monogram" aria-hidden="true">
      {#if authConfig.has_logo}
        <img src={brandLogoUrl()} alt="" />
      {:else}
        P&gt;
      {/if}
    </div>
    <div class="welcome-copy">
      <strong>Welcome:{loadingWelcomeDisplayName}</strong>
      <div class="welcome-loading-track" aria-hidden="true"><i></i></div>
      <div class="welcome-boot-log" aria-label="Session startup status">
        <samp>[ SESSION AUTHENTICATED ]</samp>
        <samp>{loadingWelcomeDisplayName}@pandan</samp>
        <samp
          >dashboard.init --profile={loadingWelcomeDisplayName.toLowerCase()}</samp
        >
      </div>
    </div>
  </div>
{/if}

{#if setupRequired}
  <main
    class="auth-shell"
    style:--login-background={wallpaperBackground("login")}
    data-od-id="administrator-onboarding"
  >
    <div class="auth-brand" aria-label="Pandan">
      <span class="auth-brand-glyph" aria-hidden="true">
        {#if authConfig.has_logo}
          <img src={brandLogoUrl()} alt="" />
        {:else}
          P&gt;
        {/if}
      </span>
      <span>PANDAN</span>
    </div>
    <aside class="auth-context" aria-labelledby="setup-context-title">
      <div class="auth-context-copy">
        <span>[ FIRST RUN ]</span>
        <h2 id="setup-context-title">Initialize your workspace.</h2>
        <p>
          Claim the administrator account, then configure dashboards, users, and
          connected services from one control surface.
        </p>
      </div>
      <dl class="auth-capabilities">
        <div>
          <dt>Administration</dt>
          <dd>User roles and account access</dd>
        </div>
        <div>
          <dt>Personalization</dt>
          <dd>Widgets, wallpaper, and display tuning</dd>
        </div>
        <div>
          <dt>Providers</dt>
          <dd>Encrypted service credentials</dd>
        </div>
      </dl>
    </aside>
    <section
      class="auth-card setup-card"
      aria-labelledby="setup-title"
      data-od-id="administrator-setup-card"
    >
      <div class="setup-badge">Setup required</div>
      <div class="auth-copy">
        <p class="widget-kicker">[ INSTALLATION OWNER ]</p>
        <h1 id="setup-title">Create your administrator.</h1>
        <p>
          Create this first account with a password or your configured single
          sign-on provider. It owns the workspace and can manage every user who
          joins later.
        </p>
      </div>

      <form
        class="auth-form setup-form"
        onsubmit={completeSetup}
        data-od-id="administrator-setup-form"
      >
        <label for="setup-name">Display name</label>
        <input
          id="setup-name"
          class="text-input"
          bind:value={authDisplayName}
          autocomplete="name"
          maxlength="60"
          required
        />

        <label for="setup-email">Administrator email</label>
        <input
          id="setup-email"
          class="text-input"
          type="email"
          bind:value={authEmail}
          autocomplete="email"
          maxlength="254"
          required
        />

        <div class="password-label">
          <label for="setup-password">Password</label><span
            >10 characters minimum</span
          >
        </div>
        <input
          id="setup-password"
          class="text-input"
          type="password"
          bind:value={authPassword}
          autocomplete="new-password"
          minlength="10"
          maxlength="128"
          required
        />

        {#if authError || data.error}
          <p class="form-error" role="alert">{authError || data.error}</p>
        {/if}

        <button
          class="ui-button ui-button--primary primary-btn auth-submit"
          type="submit"
          disabled={authenticating}
          data-od-id="create-administrator"
        >
          {authenticating ? "Securing workspace…" : "Create administrator"}
        </button>
      </form>

      {#if authConfig.oidc_enabled}
        <div class="auth-divider">
          <span>or</span>
        </div>
        <button
          class="ui-button ui-button--secondary oidc-btn"
          type="button"
          onclick={() => window.location.assign("/api/auth/oidc/start")}
          disabled={authenticating}
          data-od-id="oidc-create-administrator"
        >
          Create with {authConfig.oidc_provider_name ?? "single sign-on"}
          <ArrowRight size={18} strokeWidth={1.8} aria-hidden="true" />
        </button>
      {/if}

      <div class="setup-note">
        <p>
          Only one initial administrator can be created. This setup closes
          permanently after success.
        </p>
      </div>
    </section>
    <p class="auth-footnote">
      One-time setup. Encrypted password. Private dashboard.
    </p>
  </main>
{:else if !dashboard}
  <main
    class="auth-shell auth-shell--login"
    style:--login-background={wallpaperBackground("login")}
    style:--login-wallpaper-blur={`${authConfig.login_background_blur}px`}
    style:--login-wallpaper-brightness={`${authConfig.login_background_brightness}%`}
    style:--login-wallpaper-contrast={`${authConfig.login_background_contrast}%`}
    style:--login-wallpaper-saturation={`${authConfig.login_background_saturation}%`}
    data-od-id="login-page"
  >
    <div class="auth-brand" aria-label="Pandan">
      <span class="auth-brand-glyph" aria-hidden="true">
        {#if authConfig.has_logo}
          <img src={brandLogoUrl()} alt="" />
        {:else}
          P&gt;
        {/if}
      </span>
      <span>PANDAN</span>
    </div>
    <aside class="auth-context" aria-labelledby="auth-context-title">
      <div class="auth-context-copy">
        <span>[ PRIVATE WORKSPACE ]</span>
        <h2 id="auth-context-title">Your private workspace.</h2>
        <p>
          Return to your dashboards, tasks, calendars, feeds, journal, and
          release activity.
        </p>
      </div>
      <dl class="auth-capabilities">
        <div>
          <dt>Dashboard</dt>
          <dd>Configurable widgets and appearance</dd>
        </div>
        <div>
          <dt>Planning</dt>
          <dd>Tasks, calendars, and journal</dd>
        </div>
        <div>
          <dt>Sources</dt>
          <dd>Feeds, video, and release activity</dd>
        </div>
      </dl>
    </aside>
    <section
      class="auth-card"
      aria-labelledby="auth-title"
      data-od-id="account-access-card"
    >
      <div class="auth-copy">
        <p class="widget-kicker">[ ACCOUNT ACCESS ]</p>
        <h1 id="auth-title">
          {!passwordAccessEnabled || authMode === "login"
            ? "Welcome back."
            : "Make it yours."}
        </h1>
        <p>
          {!passwordAccessEnabled
            ? "Continue with your organization’s single sign-on provider."
            : authMode === "login"
              ? "Sign in to return to your widgets, tasks, and preferences."
              : "Create an account for a private dashboard that follows your settings."}
        </p>
      </div>

      {#if authConfig.password_login_enabled && authConfig.password_registration_enabled}
        <div class="auth-modes" aria-label="Account access mode">
          <button
            type="button"
            aria-pressed={authMode === "login"}
            onclick={() => setAuthMode("login")}>Sign in</button
          >
          <button
            type="button"
            aria-pressed={authMode === "register"}
            onclick={() => setAuthMode("register")}>Create account</button
          >
        </div>
      {/if}

      {#if (authMode === "login" && authConfig.password_login_enabled) || (authMode === "register" && authConfig.password_registration_enabled)}
        <form
          class="auth-form"
          onsubmit={authenticate}
          data-od-id="account-access-form"
        >
          {#if authMode === "register"}
            <label for="display-name">Display name</label>
            <input
              id="display-name"
              class="text-input"
              bind:value={authDisplayName}
              autocomplete="name"
              maxlength="60"
              required
            />
          {/if}

          <label for="email">Email</label>
          <input
            id="email"
            class="text-input"
            type="email"
            bind:value={authEmail}
            autocomplete="email"
            maxlength="254"
            required
          />

          <div class="password-label">
            <label for="password">Password</label><span
              >10 characters minimum</span
            >
          </div>
          <input
            id="password"
            class="text-input"
            type="password"
            bind:value={authPassword}
            autocomplete={authMode === "login"
              ? "current-password"
              : "new-password"}
            minlength="10"
            maxlength="128"
            required
          />

          <button
            class="ui-button ui-button--primary primary-btn auth-submit"
            type="submit"
            disabled={authenticating}
            data-od-id="account-submit"
          >
            {authenticating
              ? "One moment…"
              : authMode === "login"
                ? "Enter dashboard"
                : "Create my dashboard"}
          </button>
        </form>
      {/if}

      {#if authError || data.error}
        <p class="form-error" role="alert">{authError || data.error}</p>
      {/if}

      {#if authConfig.oidc_enabled}
        {#if passwordAccessEnabled}<div class="auth-divider">
            <span>or</span>
          </div>{/if}
        <button
          class="ui-button ui-button--secondary oidc-btn"
          type="button"
          onclick={() => window.location.assign("/api/auth/oidc/start")}
          data-od-id="oidc-login"
        >
          Continue with {authConfig.oidc_provider_name ?? "single sign-on"}
          <ArrowRight size={18} strokeWidth={1.8} aria-hidden="true" />
        </button>
      {/if}
    </section>
    <p class="auth-footnote">
      Secure sessions. Personal settings. Private tasks.
    </p>
  </main>
{:else}
  <div
    class={[
      "dashboard-app",
      layoutEditing && "is-editing",
      sidebarOpen && "sidebar-is-open",
      sidebarCollapsed && "sidebar-is-collapsed",
    ]}
    style:--dashboard-background={wallpaperBackground("welcome")}
    style:--wallpaper-blur={`${dashboard.appearance.background_blur}px`}
    style:--wallpaper-brightness={`${dashboard.appearance.background_brightness}%`}
    style:--wallpaper-contrast={`${dashboard.appearance.background_contrast}%`}
    style:--wallpaper-saturation={`${dashboard.appearance.background_saturation}%`}
    data-od-id="dashboard-shell"
  >
    {#if podcastPlayer.source && podcastPlayer.visualizationMode !== "off"}
      <AudioVisualization />
    {/if}

    <aside
      id="primary-sidebar"
      class="dashboard-sidebar"
      inert={mobileNavigation.current && !sidebarOpen}
      {@attach captureSidebar}
      onpointerover={showSidebarHint}
      onpointerout={hideSidebarHint}
      onfocusin={showSidebarHint}
      onfocusout={hideSidebarHint}
      data-od-id="primary-sidebar"
    >
      <button
        class="sidebar-brand"
        type="button"
        onclick={() => openProductPage("dashboard")}
        aria-label="Open dashboard"
        aria-describedby="sidebar-desc-brand"
        data-sidebar-title="Pandan dashboard"
        data-sidebar-description="Return to your personal dashboard overview."
      >
        <span class="brand-glyph">
          {#if authConfig.has_logo}
            <img src={brandLogoUrl()} alt="" />
          {:else}
            P&gt;
          {/if}
        </span>
        <span class="brand-word">PANDAN / OS</span>
      </button>
      <span id="sidebar-desc-brand" class="sr-only"
        >Return to your personal dashboard overview.</span
      >

      <nav class="sidebar-nav" aria-label="Primary navigation">
        {#each productPages as item (item.id)}
          {@const PageIcon = item.icon}
          {#if item.id === "kanban"}
            <div class="sidebar-nav-group" data-od-id="nav-kanban-group">
              <button
                class="sidebar-link"
                type="button"
                aria-current={activeSection === "kanban" ? "page" : undefined}
                aria-expanded={kanbanMenuOpen && !sidebarCollapsed}
                aria-controls={!sidebarCollapsed
                  ? "sidebar-kanban-submenu"
                  : undefined}
                aria-describedby="sidebar-desc-kanban"
                onclick={() => {
                  kanbanMenuOpen = !kanbanMenuOpen;
                  if (activeSection !== "kanban") openKanbanSection("boards");
                }}
                data-sidebar-title={item.label}
                data-sidebar-description={item.description}
                data-od-id="nav-kanban"
              >
                <span class="sidebar-index">{item.code}</span>
                <PageIcon size={19} strokeWidth={1.7} aria-hidden="true" />
                <span>Kanban</span>
                <ChevronDown
                  class={kanbanMenuOpen ? "is-open" : undefined}
                  size={15}
                  strokeWidth={1.7}
                  aria-hidden="true"
                />
              </button>
              <span id="sidebar-desc-kanban" class="sr-only"
                >{item.description}</span
              >
              {#if !sidebarCollapsed}
                <div
                  id="sidebar-kanban-submenu"
                  class="sidebar-submenu-accordion"
                  aria-hidden={!kanbanMenuOpen}
                  inert={!kanbanMenuOpen}
                  {@attach motionDisclosure(kanbanMenuOpen)}
                >
                  <div class="sidebar-submenu" aria-label="Kanban navigation">
                    {#each kanbanSubmenuItems as submenuItem (submenuItem.id)}
                      <button
                        type="button"
                        class:active={activeSection === "kanban" &&
                          kanbanSection === submenuItem.id}
                        aria-describedby={`sidebar-desc-kanban-${submenuItem.id}`}
                        onclick={() => openKanbanSection(submenuItem.id)}
                        data-sidebar-title={submenuItem.label}
                        data-sidebar-description={submenuItem.description}
                        >{submenuItem.label}</button
                      >
                      <span
                        id={`sidebar-desc-kanban-${submenuItem.id}`}
                        class="sr-only">{submenuItem.description}</span
                      >
                    {/each}
                  </div>
                </div>
              {/if}
            </div>
          {:else}
            <button
              class="sidebar-link"
              type="button"
              aria-current={activeSection === item.id ? "page" : undefined}
              aria-describedby={`sidebar-desc-${item.id}`}
              onclick={() => openProductPage(item.id)}
              data-sidebar-title={item.label}
              data-sidebar-description={item.description}
              data-od-id={`nav-${item.id}`}
            >
              <span class="sidebar-index">{item.code}</span>
              <PageIcon size={19} strokeWidth={1.7} aria-hidden="true" />
              <span>{item.label}</span>
            </button>
            <span id={`sidebar-desc-${item.id}`} class="sr-only"
              >{item.description}</span
            >
          {/if}
        {/each}

        {#if dashboard.embedded_pages.global.length}
          <div
            class="sidebar-custom-group"
            data-od-id="nav-global-custom-pages"
          >
            <span class="sidebar-custom-group-label">Global custom</span>
            {#each dashboard.embedded_pages.global as page (page.id)}
              <div
                class="sidebar-custom-entry"
                data-sidebar-title={page.title}
                data-sidebar-description={page.description}
              >
                <button
                  class="sidebar-link sidebar-link--custom"
                  type="button"
                  aria-label={activePage.kind === "embedded" &&
                  activePage.id === page.id
                    ? `Reload ${page.title}`
                    : `Open ${page.title}`}
                  aria-current={activePage.kind === "embedded" &&
                  activePage.id === page.id
                    ? "page"
                    : undefined}
                  onclick={() => openEmbeddedPage(page.id)}
                  data-od-id={`nav-global-custom-${page.id}`}
                >
                  <b class="sidebar-custom-marker" aria-hidden="true">G</b>
                  <span class="sidebar-custom-icon" aria-hidden="true">
                    <EmbeddedPageIcon
                      pageId={page.id}
                      updatedAt={page.updated_at}
                      iconKind={page.icon_kind}
                      iconValue={page.icon_value}
                      size={18}
                    />
                  </span>
                  <span class="sidebar-custom-title">{page.title}</span>
                </button>
                <!-- eslint-disable svelte/no-navigation-without-resolve -- user-saved external destination -->
                <a
                  class="ui-button ui-button--ghost ui-button--icon sidebar-custom-external"
                  href={page.url}
                  target="_blank"
                  rel="external noopener noreferrer"
                  aria-label={`Open ${page.title} externally`}
                  title="Open externally"
                  data-od-id={`open-global-custom-${page.id}-externally`}
                >
                  <ExternalLink
                    size={16}
                    strokeWidth={1.8}
                    aria-hidden="true"
                  />
                </a>
                <!-- eslint-enable svelte/no-navigation-without-resolve -->
              </div>
            {/each}
          </div>
        {/if}

        {#if dashboard.embedded_pages.personal.length}
          <div
            class="sidebar-custom-group"
            data-od-id="nav-personal-custom-pages"
          >
            <span class="sidebar-custom-group-label">Personal custom</span>
            {#each dashboard.embedded_pages.personal as page (page.id)}
              <div
                class="sidebar-custom-entry"
                data-sidebar-title={page.title}
                data-sidebar-description={page.description}
              >
                <button
                  class="sidebar-link sidebar-link--custom"
                  type="button"
                  aria-label={activePage.kind === "embedded" &&
                  activePage.id === page.id
                    ? `Reload ${page.title}`
                    : `Open ${page.title}`}
                  aria-current={activePage.kind === "embedded" &&
                  activePage.id === page.id
                    ? "page"
                    : undefined}
                  onclick={() => openEmbeddedPage(page.id)}
                  data-od-id={`nav-personal-custom-${page.id}`}
                >
                  <b class="sidebar-custom-marker" aria-hidden="true">U</b>
                  <span class="sidebar-custom-icon" aria-hidden="true">
                    <EmbeddedPageIcon
                      pageId={page.id}
                      updatedAt={page.updated_at}
                      iconKind={page.icon_kind}
                      iconValue={page.icon_value}
                      size={18}
                    />
                  </span>
                  <span class="sidebar-custom-title">{page.title}</span>
                </button>
                <!-- eslint-disable svelte/no-navigation-without-resolve -- user-saved external destination -->
                <a
                  class="ui-button ui-button--ghost ui-button--icon sidebar-custom-external"
                  href={page.url}
                  target="_blank"
                  rel="external noopener noreferrer"
                  aria-label={`Open ${page.title} externally`}
                  title="Open externally"
                  data-od-id={`open-personal-custom-${page.id}-externally`}
                >
                  <ExternalLink
                    size={16}
                    strokeWidth={1.8}
                    aria-hidden="true"
                  />
                </a>
                <!-- eslint-enable svelte/no-navigation-without-resolve -->
              </div>
            {/each}
          </div>
        {/if}
      </nav>

      <div class="sidebar-footer">
        <div class="sidebar-utilities-shell">
          {#key `${dashboard.settings.location}:${dashboard.settings.timezone}:${dashboard.settings.temperature_unit}:${dashboard.settings.sidebar_timezones.join("|")}`}
            <SidebarUtilities
              settings={dashboard.settings}
              onToast={showToast}
              onSettingsChange={applySidebarSettings}
            />
          {/key}
        </div>
        <button
          class="sidebar-link"
          type="button"
          aria-current={activeSection === "settings" ? "page" : undefined}
          onclick={() => openSettings("preferences")}
          aria-describedby="sidebar-desc-settings"
          data-sidebar-title="Settings"
          data-sidebar-description="Manage your profile, appearance, authentication, and integrations."
          data-od-id="open-user-settings"
        >
          <span class="sidebar-index">13</span>
          <Settings size={19} strokeWidth={1.7} aria-hidden="true" />
          <span>Settings</span>
        </button>
        <span id="sidebar-desc-settings" class="sr-only"
          >Manage your profile, appearance, authentication, and integrations.</span
        >
        <button
          class="sidebar-profile"
          type="button"
          onclick={() => openSettings("user-settings")}
          aria-label="Open account settings"
          aria-describedby="sidebar-desc-account"
          data-sidebar-title="Account"
          data-sidebar-description="Review your account identity, role, and personal preferences."
        >
          <span class="sidebar-avatar">
            {#if avatarAvailable}
              <img
                src={avatarUrl()}
                alt=""
                onload={() => (avatarAvailable = true)}
                onerror={() => (avatarAvailable = false)}
              />
            {:else}
              {profileInitials}
            {/if}
          </span>
          <span class="sidebar-profile-copy">
            <strong>{dashboard.settings.display_name}</strong>
            <small>{dashboard.user.role}</small>
          </span>
          <Ellipsis size={18} strokeWidth={1.7} aria-hidden="true" />
        </button>
        <span id="sidebar-desc-account" class="sr-only"
          >Review your account identity, role, and personal preferences.</span
        >
      </div>

      {#if sidebarHint}
        <div
          class="sidebar-hint"
          aria-hidden="true"
          style:--sidebar-hint-y={`${sidebarHint.top}px`}
          data-od-id="sidebar-context-popup"
        >
          <strong>{sidebarHint.title}</strong>
          <p>{sidebarHint.description}</p>
        </div>
      {/if}
    </aside>

    <button
      class="sidebar-scrim"
      type="button"
      aria-label="Close navigation"
      onclick={() => (sidebarOpen = false)}
    ></button>

    <main class="dashboard-main" data-od-id="dashboard-main">
      <header class="dashboard-header">
        <div class="dashboard-title-group">
          <button
            class="ui-button ui-button--ghost ui-button--icon mobile-menu-button"
            type="button"
            aria-label={mobileNavigation.current
              ? sidebarOpen
                ? "Close navigation"
                : "Open navigation"
              : sidebarCollapsed
                ? "Expand sidebar"
                : "Collapse sidebar"}
            aria-controls="primary-sidebar"
            aria-expanded={mobileNavigation.current
              ? sidebarOpen
              : !sidebarCollapsed}
            title={mobileNavigation.current
              ? sidebarOpen
                ? "Close navigation"
                : "Open navigation"
              : sidebarCollapsed
                ? "Expand sidebar"
                : "Collapse sidebar"}
            onclick={toggleSidebar}
            data-od-id="toggle-sidebar"
          >
            <Menu size={20} strokeWidth={1.7} aria-hidden="true" />
          </button>
          <div>
            <h1>$ {activeSectionLabel.toLowerCase()}</h1>
            <p>
              SYS.DATE / {dateLabel} · SYS.TIME /
              <time
                class="dashboard-header-clock"
                datetime={currentTime.toISOString()}>{timeLabel}</time
              >
              {timezoneLabel}
            </p>
          </div>
        </div>

        <div class="dashboard-header-actions">
          <button
            class="ui-button ui-button--ghost ui-button--icon header-icon-button"
            type="button"
            aria-label="Search"
            onclick={openCommand}
          >
            <Search size={19} strokeWidth={1.7} aria-hidden="true" />
          </button>
          {#key ntfyRevision}
            <NtfyPopover
              userId={dashboard.user.id}
              onOpenAll={openNotificationCenter}
              onNotification={showNotificationToast}
              onToast={(message) => showToast(message, "bottom-right", 4200)}
            />
          {/key}
          {#if activeSection === "dashboard"}
            <button
              class={["dashboard-edit-button", layoutEditing && "is-active"]}
              type="button"
              aria-pressed={layoutEditing}
              disabled={savingLayout}
              onclick={toggleLayoutEditing}
              data-od-id="edit-dashboard-layout"
            >
              <SlidersHorizontal
                size={18}
                strokeWidth={1.7}
                aria-hidden="true"
              />
              <span>{layoutEditing ? "Done" : "Edit layout"}</span>
            </button>
            {#if layoutEditing}
              <button
                class="dashboard-edit-button dashboard-template-button"
                type="button"
                disabled={savingLayout}
                onclick={openDashboardTemplates}
                data-od-id="open-dashboard-templates"
              >
                <Columns3 size={18} strokeWidth={1.7} aria-hidden="true" />
                <span>Templates</span>
              </button>
            {/if}
            <button
              class="ui-button ui-button--primary dashboard-add-button"
              type="button"
              onclick={openWidgetLibrary}
              data-od-id="open-widget-library"
            >
              <Plus size={18} strokeWidth={1.8} aria-hidden="true" />
              <span>Add widget</span>
            </button>
          {/if}
          <a
            class="ui-button ui-button--secondary github-star-button"
            href="https://github.com/NekoShinobi/pandan"
            target="_blank"
            rel="noreferrer"
            title="Star Pandan on GitHub"
            data-od-id="github-star-link"
          >
            <Star size={17} strokeWidth={1.7} aria-hidden="true" />
            <span>GitHub Star</span>
          </a>
        </div>
      </header>

      {#key `${activePage.kind}:${activePage.id}`}
        <div
          class={[
            "product-view",
            activeSection !== "youtube" && "is-translucent",
            activeSection === "settings" && "is-settings",
          ]}
        >
          {#if activeSection === "dashboard"}
            <section class="dashboard-home" data-od-id="dashboard-overview">
              {#if data.error}
                <div class="api-notice" role="status">
                  {data.error}. Start the Rust API to load persisted widgets.
                </div>
              {/if}

              <section
                class="dashboard-widget-workspace"
                data-od-id="dashboard-widget-workspace"
              >
                <div
                  class={[
                    "grid-stack",
                    "widget-canvas",
                    draggedWidgetId && "is-dragging",
                  ]}
                  role="list"
                  aria-label="Dashboard widgets"
                  data-od-id="widget-grid-dashboard"
                  {@attach gridAttachment(0)}
                >
                  {#each dashboardWidgets() as widget (widget.id)}
                    <div
                      class="grid-stack-item"
                      {...gridAttributes(widget)}
                      data-widget-id={widget.id}
                    >
                      <div class="grid-stack-item-content">
                        <DashboardWidgetCard
                          {widget}
                          editing={layoutEditing}
                          {highlightColor}
                          {tasks}
                          settings={dashboard.settings}
                          {completedCount}
                          {todayTasks}
                          {todayCompletedCount}
                          {todayTaskProgress}
                          {firstName}
                          clocks={dashboardClocks}
                          {clockMarks}
                          {dateLabel}
                          calendarMonthLabel={dashboardCalendarMonthLabel}
                          calendarWeekdays={dashboardCalendarWeekdays}
                          calendarDays={dashboardCalendarDays}
                          calendarEventsByDate={dashboardCalendarEventsByDate}
                          {bookmarks}
                          onToggleTask={toggleTask}
                          onCreateTask={addTask}
                          onClearCompleted={clearCompleted}
                          onStartFocus={startDashboardFocusSession}
                          onToast={showToast}
                          onShowCurrentMonth={showCurrentDashboardCalendarMonth}
                          onChangeCalendarMonth={changeDashboardCalendarMonth}
                          onOpenCalendarDate={openDashboardCalendarDate}
                          onManageBookmarks={openBookmarkManager}
                          onOpenContextMenu={openWidgetContextMenu}
                          onUpdateWidget={updateWidgetInstance}
                          onRegisterEditor={registerWidgetEditor}
                        />
                      </div>
                    </div>
                  {/each}
                </div>
                {#if dashboardWidgets().length === 0}
                  <button
                    class="empty-workspace"
                    type="button"
                    onclick={openWidgetLibrary}
                    data-od-id="add-first-dashboard-widget"
                  >
                    Add the first widget to your dashboard
                  </button>
                {/if}
              </section>
              {#if layoutEditing && widgetContextMenu}
                {@const contextMenu = widgetContextMenu}
                <div
                  class="widget-context-menu"
                  role="menu"
                  tabindex="-1"
                  aria-label={`${contextMenu.title} widget actions`}
                  style:left={`${contextMenu.x}px`}
                  style:top={`${contextMenu.y}px`}
                  data-widget-context-menu
                  data-od-id="widget-context-menu"
                  oncontextmenu={(event) => event.preventDefault()}
                >
                  <span class="widget-context-menu-title"
                    >{contextMenu.title}</span
                  >
                  <button
                    bind:this={widgetContextMenuButton}
                    class="widget-context-edit"
                    type="button"
                    role="menuitem"
                    disabled={savingLayout}
                    onclick={() => editWidget(contextMenu.widget)}
                    data-od-id="edit-dashboard-widget"
                  >
                    <Pencil size={16} strokeWidth={1.8} aria-hidden="true" />
                    <span>Edit widget</span>
                  </button>
                  <button
                    class="widget-context-delete"
                    type="button"
                    role="menuitem"
                    disabled={savingLayout}
                    onclick={() => removeWidget(contextMenu.widget)}
                    data-od-id="delete-dashboard-widget"
                  >
                    <Trash2 size={16} strokeWidth={1.8} aria-hidden="true" />
                    <span>Delete widget</span>
                  </button>
                </div>
              {/if}
            </section>
          {:else if activeSection === "announcements"}
            <LazyPage
              page={import("#lib/AnnouncementsPage.svelte")}
              props={{ viewerRole: dashboard.user.role }}
            />
          {:else if activeSection === "bookmarks"}
            <LazyPage
              page={import("#lib/BookmarksPage.svelte")}
              props={{
                administrator: dashboard.user.role === "administrator",
                onToast: showToast,
              }}
            />
          {:else if activeSection === "tasks"}
            <section class="feature-page product-page" data-od-id="tasks-page">
              <div class="feature-page-intro task-page-intro page-header">
                <div>
                  <TypedHeading
                    text={`$ tasks --${taskView}`}
                    odId="tasks-heading"
                  />
                  {#key taskView}
                    <p class="view-swap-copy">
                      {taskView === "active"
                        ? "Plan work with due dates, priorities, labels, recurring schedules, and subtasks."
                        : "Review tasks removed from the active plan, restore what matters, or delete them permanently."}
                    </p>
                  {/key}
                </div>
              </div>
              <div
                class="task-page-actions"
                role="group"
                aria-label="Task controls"
                data-od-id="task-toolbar"
              >
                <button
                  class="ui-button ui-button--primary primary-btn task-create-button"
                  type="button"
                  onclick={() => openTaskEditor()}
                  data-od-id="create-task"
                >
                  <Plus size={17} strokeWidth={1.8} aria-hidden="true" />
                  New task
                </button>
                <nav class="task-view-menu" aria-label="Task views">
                  <button
                    class={[
                      "ui-button",
                      "task-view-menu-button",
                      taskViewTarget === "active" && "is-active",
                    ]}
                    type="button"
                    aria-label={`Active tasks, ${tasks.length}`}
                    aria-pressed={taskViewTarget === "active"}
                    onclick={() => selectTaskView("active")}
                    data-od-id="view-active-tasks"
                  >
                    Active
                    <span class="task-view-count">{tasks.length}</span>
                  </button>
                  <button
                    class={[
                      "ui-button",
                      "task-view-menu-button",
                      taskViewTarget === "archived" && "is-active",
                    ]}
                    type="button"
                    aria-label={`Archived tasks, ${archivedTaskCount}`}
                    aria-pressed={taskViewTarget === "archived"}
                    onclick={() => selectTaskView("archived")}
                    data-od-id="view-archived-tasks"
                  >
                    Archived
                    <span class="task-view-count">{archivedTaskCount}</span>
                  </button>
                </nav>
                {#if taskLabelOptions.length}
                  <label class="task-label-filter">
                    <span>
                      <Tag size={14} strokeWidth={1.8} aria-hidden="true" />
                      Label
                    </span>
                    <select
                      bind:value={taskLabelFilter}
                      aria-label="Filter tasks by label"
                      data-od-id="filter-tasks-by-label"
                    >
                      <option value="">All labels</option>
                      {#each taskLabelOptions as label (label)}
                        <option value={label}>{label}</option>
                      {/each}
                    </select>
                  </label>
                {/if}
              </div>
              <div class="tasks-page-layout">
                <section
                  class="tasks-worklist view-swap"
                  data-view-phase={taskViewSwap.phase}
                  data-view-direction={taskViewSwap.direction}
                  {@attach taskViewSwap.attach}
                  data-od-id={taskView === "active"
                    ? "task-due-groups"
                    : "archived-task-list"}
                >
                  {#snippet taskRow(task: Task, archived: boolean)}
                    <article
                      class={[
                        "task-page-row",
                        task.completed && "is-complete",
                        archived && "is-archived",
                      ]}
                      data-od-id={`task-row-${task.id}`}
                    >
                      <div class="task-row-main">
                        {#if archived}
                          <span class="task-archive-marker" aria-hidden="true">
                            <ArchiveIcon size={16} strokeWidth={1.8} />
                          </span>
                        {/if}
                        <button
                          class="task-row-content"
                          type="button"
                          aria-expanded={expandedTaskIds.has(task.id)}
                          aria-controls={`task-details-${task.id}`}
                          onclick={() => toggleTaskDetails(task.id)}
                          data-od-id={`expand-task-${task.id}`}
                        >
                          <span class="task-row-heading">
                            {#if task.priority !== "none"}
                              <NtfyPriority
                                priority={taskPriorityLevel(task.priority)}
                                ariaLabel={`${taskPriorityLabel(task.priority)} priority`}
                              />
                            {/if}
                            <strong>{task.title}</strong>
                            <ChevronDown
                              class={expandedTaskIds.has(task.id)
                                ? "is-expanded"
                                : ""}
                              size={16}
                              strokeWidth={1.8}
                              aria-hidden="true"
                            />
                          </span>
                          <span class="task-row-metadata">
                            {#if task.due_date}
                              <span>
                                <CalendarDays
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {formatTaskDate(task.due_date)}
                              </span>
                              {#if taskDueLabel(task)}
                                <span
                                  class={[
                                    "task-due-indicator",
                                    taskDayDistance(
                                      task.due_date,
                                      currentTime,
                                      dashboardTimezone,
                                    ) < 0 && "task-overdue-indicator",
                                  ]}
                                >
                                  {taskDueLabel(task)}
                                </span>
                              {/if}
                            {/if}
                            {#if task.repeat_rule !== "none"}
                              <span>
                                <Repeat2
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {taskRepeatLabel(task)}
                              </span>
                              <span
                                aria-label={`Completed ${task.completion_count} ${task.completion_count === 1 ? "time" : "times"}`}
                              >
                                <Check
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {task.completion_count}
                                {task.completion_count === 1
                                  ? "completion"
                                  : "completions"}
                              </span>
                            {/if}
                            {#if task.last_completed_on}
                              <span>
                                <Check
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {task.repeat_rule === "none"
                                  ? "Completed"
                                  : "Last checked"}
                                {formatTaskDate(task.last_completed_on)}
                              </span>
                            {/if}
                            {#if task.subtasks.length}
                              <span>
                                <CheckSquare2
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {task.subtasks.filter((item) => item.completed)
                                  .length}/{task.subtasks.length}
                              </span>
                            {/if}
                            {#if task.attachments.length}
                              <span>
                                <Paperclip
                                  size={13}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                {task.attachments.length}
                              </span>
                            {/if}
                          </span>
                          {#if task.labels.length}
                            <span class="task-label-list">
                              {#each task.labels as label (label)}
                                <span>{label}</span>
                              {/each}
                            </span>
                          {/if}
                        </button>
                        <div
                          class={[
                            "task-row-actions",
                            taskMenuId === task.id && "has-open-menu",
                          ]}
                          role="group"
                          aria-label={`Actions for ${task.title}`}
                          data-task-action-menu
                        >
                          {#if !archived}
                            <button
                              class="ui-button ui-button--secondary ui-button--icon task-complete-button"
                              type="button"
                              disabled={taskActionId === task.id}
                              aria-label={task.completed
                                ? `Mark ${task.title} incomplete`
                                : `Complete ${task.title}`}
                              aria-pressed={task.completed}
                              title={task.completed
                                ? "Reopen task"
                                : "Check task"}
                              data-tip={task.completed
                                ? "Reopen task"
                                : "Check task"}
                              onclick={() => toggleTask(task)}
                              data-od-id={`check-task-${task.id}`}
                            >
                              {#if task.completed}
                                <RotateCcw
                                  size={15}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                              {:else}
                                <Check
                                  size={16}
                                  strokeWidth={1.9}
                                  aria-hidden="true"
                                />
                              {/if}
                            </button>
                          {/if}
                          {#if archived}
                            <button
                              class="ui-button ui-button--secondary task-row-action task-row-primary-action task-row-restore-action"
                              type="button"
                              disabled={taskActionId === task.id}
                              aria-label={`Restore ${task.title}`}
                              title="Restore task"
                              data-od-id={`restore-task-${task.id}`}
                              onclick={() => restoreTaskFromArchive(task)}
                            >
                              <RotateCcw
                                size={15}
                                strokeWidth={1.8}
                                aria-hidden="true"
                              />
                              <span>Restore</span>
                            </button>
                          {/if}
                          <button
                            class="ui-button ui-button--secondary ui-button--icon task-row-menu-trigger"
                            id={`task-actions-trigger-${task.id}`}
                            type="button"
                            disabled={taskActionId === task.id}
                            aria-label={`More actions for ${task.title}`}
                            aria-haspopup="menu"
                            aria-expanded={taskMenuId === task.id}
                            aria-controls={`task-actions-menu-${task.id}`}
                            title="More task actions"
                            data-od-id={`task-actions-${task.id}`}
                            onclick={() => toggleTaskMenu(task.id)}
                          >
                            <Ellipsis
                              size={17}
                              strokeWidth={1.8}
                              aria-hidden="true"
                            />
                          </button>
                          <div
                            class="task-row-menu"
                            id={`task-actions-menu-${task.id}`}
                            role="menu"
                            aria-label={`More actions for ${task.title}`}
                            aria-hidden={taskMenuId !== task.id}
                            inert={taskMenuId !== task.id}
                            onkeydown={handleTaskMenuKeydown}
                            {@attach motionPopover(taskMenuId === task.id, {
                              closedY: -6,
                            })}
                          >
                            <button
                              type="button"
                              role="menuitem"
                              disabled={taskActionId === task.id}
                              aria-label={`Clone ${task.title}`}
                              data-od-id={`clone-task-${task.id}`}
                              onclick={() => cloneTaskFromMenu(task)}
                            >
                              <Copy
                                size={15}
                                strokeWidth={1.8}
                                aria-hidden="true"
                              />
                              <span>Clone task</span>
                            </button>
                            {#if !archived}
                              <button
                                type="button"
                                role="menuitem"
                                disabled={taskActionId === task.id}
                                aria-label={`Edit ${task.title}`}
                                data-od-id={`edit-task-${task.id}`}
                                onclick={() => openTaskEditor(task)}
                              >
                                <Pencil
                                  size={15}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                <span>Edit task</span>
                              </button>
                              <button
                                type="button"
                                role="menuitem"
                                disabled={taskActionId === task.id}
                                aria-label={task.completed
                                  ? `Change completion date for ${task.title}`
                                  : `Complete ${task.title} on a custom date`}
                                data-od-id={`complete-task-on-date-${task.id}`}
                                onclick={() => openTaskCompletionDialog(task)}
                              >
                                <CalendarDays
                                  size={15}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                <span>
                                  {task.completed
                                    ? "Change completion date"
                                    : "Check on date"}
                                </span>
                              </button>
                              <button
                                type="button"
                                role="menuitem"
                                disabled={taskActionId === task.id}
                                aria-label={`Move ${task.title} to archive`}
                                data-od-id={`archive-task-${task.id}`}
                                onclick={() => archiveTaskFromList(task)}
                              >
                                <ArchiveIcon
                                  size={15}
                                  strokeWidth={1.8}
                                  aria-hidden="true"
                                />
                                <span>Archive task</span>
                              </button>
                            {/if}
                            <button
                              class={[
                                "task-row-delete-action",
                                pendingTaskDeleteId === task.id && "is-armed",
                              ]}
                              type="button"
                              role="menuitem"
                              disabled={taskActionId === task.id}
                              aria-label={pendingTaskDeleteId === task.id
                                ? `Confirm deletion of ${task.title}`
                                : `Delete ${task.title}`}
                              data-od-id={`delete-task-${task.id}`}
                              onclick={() =>
                                archived
                                  ? deleteArchivedTaskFromList(task)
                                  : deleteTaskFromList(task)}
                            >
                              <Trash2
                                size={15}
                                strokeWidth={1.8}
                                aria-hidden="true"
                              />
                              <span>
                                {pendingTaskDeleteId === task.id
                                  ? "Confirm delete"
                                  : "Delete task"}
                              </span>
                            </button>
                          </div>
                        </div>
                      </div>

                      <div
                        class="motion-disclosure-shell"
                        id={`task-details-${task.id}`}
                        aria-hidden={!expandedTaskIds.has(task.id)}
                        inert={!expandedTaskIds.has(task.id)}
                        {@attach motionDisclosure(expandedTaskIds.has(task.id))}
                      >
                        <div
                          class="task-row-details"
                          data-od-id={`task-details-${task.id}`}
                        >
                          {#if task.description}
                            <div class="task-description-block">
                              <span>Description</span>
                              <p>{task.description}</p>
                            </div>
                          {/if}
                          {#if task.subtasks.length}
                            <div class="task-subtask-block">
                              <div class="task-subtask-heading">
                                <span>Subtasks</span>
                                <small>
                                  {task.subtasks.filter(
                                    (item) => item.completed,
                                  ).length} / {task.subtasks.length} done
                                </small>
                              </div>
                              <div class="task-subtask-list">
                                {#each task.subtasks as subtask (subtask.id)}
                                  <button
                                    type="button"
                                    class={[
                                      "ui-toggle-button",
                                      "task-subtask-row",
                                      subtask.completed && "is-complete",
                                    ]}
                                    aria-pressed={subtask.completed}
                                    disabled={archived ||
                                      subtaskActionId ===
                                        `${task.id}:${subtask.id}`}
                                    aria-label={subtask.completed
                                      ? `Mark ${subtask.title} incomplete`
                                      : `Complete ${subtask.title}`}
                                    onclick={() =>
                                      !archived &&
                                      toggleSubtask(task, subtask.id)}
                                  >
                                    <span
                                      class="ui-toggle-indicator"
                                      aria-hidden="true"
                                      >{#if subtask.completed}<Check
                                          size={13}
                                        />{/if}</span
                                    >
                                    <span>{subtask.title}</span>
                                    <small
                                      >{subtask.completed
                                        ? "Done"
                                        : "Open"}</small
                                    >
                                  </button>
                                {/each}
                              </div>
                            </div>
                          {/if}
                          {#if !task.description && !task.subtasks.length}
                            <p class="task-detail-empty">
                              No description or subtasks yet.
                            </p>
                          {/if}
                        </div>
                      </div>
                    </article>
                  {/snippet}

                  {#if taskView === "active"}
                    {#if filteredActiveTasks.length}
                      {#each taskDueGroups as group (group.id)}
                        <section
                          class="task-due-group"
                          data-od-id={`task-group-${group.id}`}
                        >
                          <header class="task-due-group-heading">
                            <div>
                              <h3>{group.label}</h3>
                              <span>{group.range}</span>
                            </div>
                            <strong>{group.tasks.length}</strong>
                          </header>
                          <AnimatedList
                            items={group.tasks}
                            getKey={(task) => task.id}
                            showGradients={false}
                            enableArrowNavigation={false}
                            displayScrollbar={false}
                            class="tasks-animated-list"
                          >
                            {#snippet children(task)}
                              {@render taskRow(task, false)}
                            {/snippet}
                          </AnimatedList>
                        </section>
                      {/each}
                    {:else if tasks.length && taskLabelFilter}
                      <div class="large-empty-state">
                        <Tag size={32} strokeWidth={1.5} aria-hidden="true" />
                        <h3>No tasks labelled {taskLabelFilter}</h3>
                        <p>Choose another label or show the complete list.</p>
                        <button
                          class="ui-button ui-button--secondary"
                          type="button"
                          onclick={() => (taskLabelFilter = "")}
                        >
                          Show all labels
                        </button>
                      </div>
                    {:else}
                      <div class="large-empty-state">
                        <CheckSquare2
                          size={32}
                          strokeWidth={1.5}
                          aria-hidden="true"
                        />
                        <h3>Your task list is clear</h3>
                        <p>
                          Create a task here or use the dashboard quick add.
                        </p>
                        <button
                          class="ui-button ui-button--secondary secondary-btn"
                          type="button"
                          onclick={() => openTaskEditor()}
                          >Create your first task</button
                        >
                      </div>
                    {/if}
                  {:else if loadingArchivedTasks}
                    <div class="large-empty-state" role="status">
                      <ArchiveIcon
                        size={32}
                        strokeWidth={1.5}
                        aria-hidden="true"
                      />
                      <h3>Loading archived tasks</h3>
                      <p>Retrieving tasks stored outside the active plan.</p>
                    </div>
                  {:else if archivedTasksError}
                    <div class="large-empty-state" role="alert">
                      <ArchiveIcon
                        size={32}
                        strokeWidth={1.5}
                        aria-hidden="true"
                      />
                      <h3>Archive unavailable</h3>
                      <p>{archivedTasksError}</p>
                      <button
                        class="ui-button ui-button--secondary"
                        type="button"
                        onclick={loadArchivedTasks}
                      >
                        Retry
                      </button>
                    </div>
                  {:else if filteredArchivedTasks.length}
                    <section
                      class="task-due-group task-archive-group"
                      data-od-id="archived-tasks"
                    >
                      <header class="task-due-group-heading">
                        <div>
                          <h3>Archived tasks</h3>
                          <span>Newest archived first</span>
                        </div>
                        <strong>{filteredArchivedTasks.length}</strong>
                      </header>
                      <AnimatedList
                        items={filteredArchivedTasks}
                        getKey={(task) => task.id}
                        showGradients={false}
                        enableArrowNavigation={false}
                        displayScrollbar={false}
                        class="tasks-animated-list"
                      >
                        {#snippet children(task)}
                          {@render taskRow(task, true)}
                        {/snippet}
                      </AnimatedList>
                    </section>
                  {:else if archivedTasks.length && taskLabelFilter}
                    <div class="large-empty-state">
                      <Tag size={32} strokeWidth={1.5} aria-hidden="true" />
                      <h3>No archived tasks labelled {taskLabelFilter}</h3>
                      <p>Choose another label or show the complete archive.</p>
                      <button
                        class="ui-button ui-button--secondary"
                        type="button"
                        onclick={() => (taskLabelFilter = "")}
                      >
                        Show all labels
                      </button>
                    </div>
                  {:else}
                    <div class="large-empty-state">
                      <ArchiveIcon
                        size={32}
                        strokeWidth={1.5}
                        aria-hidden="true"
                      />
                      <h3>No archived tasks</h3>
                      <p>
                        Archived tasks will appear here until restored or
                        deleted.
                      </p>
                      <button
                        class="ui-button ui-button--secondary"
                        type="button"
                        onclick={() => selectTaskView("active")}
                      >
                        Return to active tasks
                      </button>
                    </div>
                  {/if}
                </section>
                <aside
                  class="tasks-side-rail"
                  aria-label="Task tools"
                  data-od-id="tasks-side-rail"
                >
                  <section
                    class="tasks-summary-box tasks-focus-panel"
                    data-od-id="tasks-focus-timer"
                  >
                    <div class="focus-timer-heading">
                      <span>[ FOCUS.MODE ]</span>
                      <small>{focusRunning ? "RUNNING" : "READY"}</small>
                    </div>
                    <label for="focus-subject">Focus target</label>
                    <input
                      id="focus-subject"
                      class="text-input focus-subject-input"
                      bind:value={focusSubject}
                      placeholder="What needs your attention?"
                      maxlength="120"
                    />
                    <time
                      class="focus-timer-readout"
                      datetime={`PT${focusRemainingSeconds}S`}
                      aria-live="polite">{focusTimeLabel}</time
                    >
                    <div
                      class="focus-timer-track"
                      aria-hidden="true"
                      style:--focus-progress={`${focusProgress}%`}
                    >
                      <i></i>
                    </div>
                    <div
                      class="focus-duration-options"
                      aria-label="Focus length"
                    >
                      {#each focusDurations as minutes (minutes)}
                        <button
                          type="button"
                          class:active={focusDurationMinutes === minutes}
                          aria-pressed={focusDurationMinutes === minutes}
                          disabled={focusRunning}
                          onclick={() => setFocusDuration(minutes)}
                          >{minutes}m</button
                        >
                      {/each}
                      <label class="focus-custom-duration">
                        <span class="sr-only">Custom focus duration</span>
                        <input
                          type="number"
                          min="1"
                          max="240"
                          step="1"
                          value={focusDurationMinutes}
                          style:--focus-duration-digits={Math.max(
                            2,
                            String(focusDurationMinutes).length,
                          )}
                          disabled={focusRunning}
                          aria-label="Custom focus duration in minutes"
                          oninput={(event) =>
                            setFocusDuration(event.currentTarget.valueAsNumber)}
                        />
                        <span>min</span>
                      </label>
                    </div>
                    <div class="focus-timer-actions">
                      <button
                        class="ui-button ui-button--primary primary-btn"
                        type="button"
                        onclick={startFocusSession}
                      >
                        <Play size={15} strokeWidth={1.8} aria-hidden="true" />
                        Start focus
                      </button>
                      <button
                        class="ui-button ui-button--secondary secondary-btn"
                        type="button"
                        onclick={resetFocusTimer}
                      >
                        <RotateCcw
                          size={15}
                          strokeWidth={1.8}
                          aria-hidden="true"
                        />
                        Reset
                      </button>
                    </div>
                    <dl>
                      <div>
                        <dt>Open</dt>
                        <dd>{tasks.length - completedCount}</dd>
                      </div>
                      <div>
                        <dt>Completed</dt>
                        <dd>{completedCount}</dd>
                      </div>
                    </dl>
                  </section>
                  <section
                    class="tasks-recent-panel"
                    data-od-id="recent-task-completions"
                  >
                    <header class="tasks-recent-heading">
                      <div>
                        <span>[ RECENT.CHECKS ]</span>
                        <h2>Recently completed</h2>
                      </div>
                      <strong>{recentTaskCompletions.length}</strong>
                    </header>
                    {#if recentTaskCompletions.length}
                      <ol class="tasks-recent-list">
                        {#each recentTaskCompletions as completion (completion.id)}
                          <li data-od-id={`task-completion-${completion.id}`}>
                            <div class="tasks-recent-title">
                              {#if completion.priority !== "none"}
                                <NtfyPriority
                                  priority={taskPriorityLevel(
                                    completion.priority,
                                  )}
                                  ariaLabel={`${taskPriorityLabel(completion.priority)} priority`}
                                />
                              {/if}
                              <strong>{completion.title}</strong>
                            </div>
                            <div class="tasks-recent-meta">
                              <time datetime={completion.completed_on}>
                                {taskCompletionDateLabel(
                                  completion.completed_on,
                                )}
                              </time>
                              {#if completion.was_recurring}
                                <span>
                                  <Repeat2
                                    size={12}
                                    strokeWidth={1.8}
                                    aria-hidden="true"
                                  />
                                  Recurring
                                </span>
                              {/if}
                            </div>
                          </li>
                        {/each}
                      </ol>
                    {:else}
                      <div class="tasks-recent-empty">
                        <Check size={20} strokeWidth={1.7} aria-hidden="true" />
                        <p>Completed tasks will appear here.</p>
                      </div>
                    {/if}
                  </section>
                </aside>
              </div>
            </section>
          {:else if activeSection === "kanban"}
            <LazyPage
              page={import("#lib/KanbanPage.svelte")}
              props={{
                section: kanbanSection,
                viewerId: dashboard.user.id,
              }}
            />
          {:else if activeSection === "calendar"}
            <LazyPage
              page={import("#lib/CalendarPage.svelte")}
              props={{
                tasks,
                weekStart: dashboard.settings.calendar_week_start,
                onEditTask: openCalendarTask,
                onOpenContact: openCalendarContact,
                initialDate: calendarDetailDate,
                onInitialDateHandled: () => (calendarDetailDate = null),
              }}
            />
          {:else if activeSection === "contacts"}
            <LazyPage
              page={import("#lib/ContactsPage.svelte")}
              props={{
                initialContactId: contactDetailId,
                onInitialContactHandled: () => (contactDetailId = null),
              }}
            />
          {:else if activeSection === "rss"}
            <LazyPage page={import("#lib/RssReaderPage.svelte")} props={{}} />
          {:else if activeSection === "journal"}
            <LazyPage page={import("#lib/JournalPage.svelte")} props={{}} />
          {:else if activeSection === "lines"}
            <LazyPage
              page={import("#lib/LinesPage.svelte")}
              props={{
                viewerId: dashboard.user.id,
                viewerName: dashboard.settings.display_name,
                viewerRole: dashboard.user.role,
                defaultVisibility: dashboard.settings.lines_default_visibility,
                homeToken: linesHomeToken,
              }}
            />
          {:else if activeSection === "walls"}
            <LazyPage
              page={import("#lib/WallsPage.svelte")}
              props={{
                viewerId: dashboard.user.id,
                viewerRole: dashboard.user.role,
                onwallapplied: handleWallApplied,
              }}
            />
          {:else if activeSection === "youtube"}
            <LazyPage
              page={import("#lib/YoutubePage.svelte")}
              props={{ ondownload: openDownload }}
            />
          {:else if activeSection === "downloads"}
            <LazyPage
              page={import("#lib/DownloadsPage.svelte")}
              props={{
                viewerRole: dashboard.user.role,
                initialUrl: downloadsPrefillUrl,
                onPrefillHandled: () => (downloadsPrefillUrl = ""),
              }}
            />
          {:else if activeSection === "podcasts"}
            <LazyPage
              page={import("#lib/PodcastsPage.svelte")}
              props={{ viewerRole: dashboard.user.role }}
            />
          {:else if activeSection === "music"}
            <LazyPage
              page={import("#lib/MusicPage.svelte")}
              props={{
                onOpenAccountSettings: () => openSettings("user-settings"),
                onOpenAdminSettings: () =>
                  openSettings(
                    dashboard?.user.role === "administrator"
                      ? "network-settings"
                      : "user-settings",
                  ),
              }}
            />
          {:else if activeSection === "coding"}
            <LazyPage page={import("#lib/CodingPage.svelte")} props={{}} />
          {:else if activeSection === "subscriptions"}
            <LazyPage
              page={import("#lib/SubscriptionsPage.svelte")}
              props={{}}
            />
          {:else if activeSection === "settings"}
            <section
              class="settings-page product-page"
              data-od-id="settings-page"
            >
              <div class="settings-page-intro page-header">
                <TypedHeading
                  text={`$ settings --${settingsCategory}`}
                  odId="settings-heading"
                />
                <p>
                  Manage personal preferences, account security, and
                  {dashboard.user.role === "administrator"
                    ? " instance administration"
                    : " account-owned data"} from one workspace.
                </p>
              </div>

              <div class="settings-page-layout">
                <aside
                  class="settings-category-rail"
                  aria-label="Settings categories"
                  data-od-id="settings-category-sidebar"
                >
                  <div class="settings-account-summary">
                    <span class="settings-avatar" aria-hidden="true">
                      {#if avatarAvailable}
                        <img
                          src={avatarUrl()}
                          alt=""
                          onerror={() => (avatarAvailable = false)}
                        />
                      {:else}
                        {profileInitials}
                      {/if}
                    </span>
                    <span>
                      <strong>{dashboard.settings.display_name}</strong>
                      <small>{dashboard.user.email}</small>
                    </span>
                  </div>

                  {#each settingsGroups as group (group.label)}
                    {#if !group.administratorOnly || dashboard.user.role === "administrator"}
                      <section
                        class="settings-category-group"
                        aria-labelledby={`settings-group-${group.label.toLowerCase()}`}
                        data-od-id={`settings-group-${group.label.toLowerCase()}`}
                      >
                        <h3 id={`settings-group-${group.label.toLowerCase()}`}>
                          {group.label}
                        </h3>
                        <nav aria-label={`${group.label} settings`}>
                          {#each group.items as item (item.id)}
                            <button
                              class={[
                                "settings-category-button",
                                settingsCategory === item.id && "is-active",
                              ]}
                              type="button"
                              aria-current={settingsCategory === item.id
                                ? "page"
                                : undefined}
                              onclick={() => selectSettingsCategory(item.id)}
                              data-od-id={`settings-nav-${item.id}`}
                            >
                              <strong>{item.label}</strong>
                              <small>{item.description}</small>
                            </button>
                          {/each}
                        </nav>
                      </section>
                    {/if}
                  {/each}
                </aside>

                <div
                  class="settings-page-content"
                  data-od-id={`settings-content-${settingsCategory}`}
                >
                  <header class="settings-section-heading">
                    <p class="widget-kicker">
                      [ {activeSettingsGroup.label.toUpperCase()} ]
                    </p>
                    <h3>{activeSettingsItem.label}</h3>
                    <p>{activeSettingsItem.description}</p>
                  </header>

                  {#key settingsCategory}
                    <div
                      class="settings-section-body"
                      role="region"
                      aria-label={`${activeSettingsItem.label} settings`}
                      data-od-id="settings-section-scroll"
                    >
                      {#if settingsCategory === "preferences"}
                        <div class="settings-section-stack">
                          <form
                            class="settings-section-form settings-form"
                            onsubmit={savePreferences}
                            data-od-id="preferences-form"
                          >
                            <section
                              class="settings-surface"
                              aria-labelledby="regional-preferences-heading"
                              data-od-id="regional-preferences"
                            >
                              <div class="settings-surface-heading">
                                <div>
                                  <p class="widget-kicker">
                                    [ PERSONAL DEFAULTS ]
                                  </p>
                                  <h4 id="regional-preferences-heading">
                                    Regional and content preferences
                                  </h4>
                                </div>
                                <span>Account scoped</span>
                              </div>

                              <PwaInstallSettings />

                              <div class="settings-field-grid">
                                <label
                                  class="settings-field"
                                  for="settings-location"
                                >
                                  <span>Weather location</span>
                                  <input
                                    id="settings-location"
                                    class="text-input"
                                    bind:value={settingsLocation}
                                    maxlength="80"
                                    required
                                  />
                                </label>

                                <label
                                  class="settings-field"
                                  for="settings-timezone"
                                >
                                  <span>Timezone</span>
                                  <input
                                    id="settings-timezone"
                                    class="text-input"
                                    bind:value={settingsTimezone}
                                    maxlength="80"
                                    placeholder="Europe/London"
                                    required
                                  />
                                </label>

                                <label
                                  class="settings-field"
                                  for="settings-temperature"
                                >
                                  <span>Temperature unit</span>
                                  <select
                                    id="settings-temperature"
                                    class="select-input"
                                    bind:value={settingsTemperatureUnit}
                                  >
                                    <option value="celsius">Celsius</option>
                                    <option value="fahrenheit"
                                      >Fahrenheit</option
                                    >
                                  </select>
                                </label>

                                <label
                                  class="settings-field"
                                  for="settings-calendar-week-start"
                                >
                                  <span>Calendar week starts on</span>
                                  <select
                                    id="settings-calendar-week-start"
                                    class="select-input"
                                    bind:value={settingsCalendarWeekStart}
                                    data-od-id="settings-calendar-week-start"
                                  >
                                    <option value="sunday">Sunday</option>
                                    <option value="monday">Monday</option>
                                  </select>
                                </label>

                                <label
                                  class="settings-field"
                                  for="settings-lines-visibility"
                                >
                                  <span>Lines default visibility</span>
                                  <select
                                    id="settings-lines-visibility"
                                    class="select-input"
                                    bind:value={settingsLinesDefaultVisibility}
                                    data-od-id="settings-lines-default-visibility"
                                  >
                                    <option value="private"
                                      >Private — only me</option
                                    >
                                    <option value="public"
                                      >Instance — all signed-in users</option
                                    >
                                  </select>
                                </label>
                              </div>

                              <div
                                class="highlight-color-setting"
                                data-od-id="highlight-color-setting"
                              >
                                <div>
                                  <strong>Interface highlight</strong>
                                  <p>
                                    Choose the base signal color for this
                                    account. Pandan derives readable accents,
                                    borders, and tinted terminal surfaces from
                                    it.
                                  </p>
                                </div>
                                <PandanColorPicker
                                  id="settings-highlight"
                                  label="Highlight color"
                                  helpText="Choose a preset or enter an exact six-digit color."
                                  presets={highlightColorPresets}
                                  bind:value={settingsHighlightColor}
                                />
                              </div>

                              {#if settingsError}
                                <p class="form-error" role="alert">
                                  {settingsError}
                                </p>
                              {/if}

                              <div class="settings-surface-actions">
                                <button
                                  class="ui-button ui-button--primary"
                                  type="submit"
                                  disabled={savingSettings}
                                  data-od-id="save-preferences"
                                >
                                  {savingSettings
                                    ? "Saving…"
                                    : "Save preferences"}
                                </button>
                              </div>
                            </section>
                          </form>

                          <section
                            class="settings-background-section"
                            aria-labelledby="main-background-heading"
                            data-od-id="preferences-main-background"
                          >
                            <div class="settings-subsection-heading">
                              <p class="widget-kicker">
                                [ APPEARANCE / PERSONAL ]
                              </p>
                              <h4 id="main-background-heading">
                                Main background
                              </h4>
                              <p>
                                Choose the image and processing used behind
                                signed-in pages. This never changes the public
                                Login screen.
                              </p>
                            </div>
                            <BackgroundSettings
                              slot="welcome"
                              appearance={dashboard.appearance}
                              {authConfig}
                              revision={wallpaperRevisions.welcome}
                              onMainSaved={applyMainAppearance}
                              onLoginSaved={applyLoginAppearance}
                              onRevision={refreshSettingsWallpaper}
                              onOpenWalls={openWallsFromAppearance}
                              onToast={showToast}
                            />
                          </section>
                        </div>
                      {:else if settingsCategory === "custom-pages"}
                        <LazyPage
                          page={import("#lib/EmbeddedPagesSettings.svelte")}
                          props={{
                            pages: dashboard.embedded_pages,
                            isAdministrator:
                              dashboard.user.role === "administrator",
                            onPagesChange: applyEmbeddedPages,
                            onPageDeleted: handleEmbeddedPageDeleted,
                          }}
                        />
                      {:else if settingsCategory === "user-settings"}
                        <div
                          class="settings-section-stack"
                          data-od-id="user-settings-stack"
                        >
                          <form
                            class="settings-section-form settings-form"
                            onsubmit={saveUserSettings}
                            data-od-id="user-settings-form"
                          >
                            <section
                              class="settings-surface"
                              aria-labelledby="profile-identity-heading"
                              data-od-id="profile-identity-settings"
                            >
                              <div class="settings-surface-heading">
                                <div>
                                  <p class="widget-kicker">
                                    [ ACCOUNT IDENTITY ]
                                  </p>
                                  <h4 id="profile-identity-heading">Profile</h4>
                                </div>
                                <span>
                                  {dashboard.user.role === "administrator"
                                    ? "Administrator"
                                    : "Member"}
                                </span>
                              </div>

                              <div
                                class="profile-avatar-editor"
                                data-od-id="avatar-settings"
                              >
                                <span
                                  class="settings-avatar"
                                  aria-hidden="true"
                                >
                                  {#if avatarPreviewSource()}
                                    <img
                                      src={avatarPreviewSource()}
                                      alt=""
                                      onerror={() => (avatarAvailable = false)}
                                    />
                                  {:else}
                                    {profileInitials}
                                  {/if}
                                </span>
                                <div class="profile-avatar-copy">
                                  <strong>Profile image</strong>
                                  <span
                                    >JPEG, PNG, WebP, or AVIF up to 10 MB.</span
                                  >
                                </div>
                                <div class="profile-avatar-actions">
                                  <label
                                    class="ui-button ui-button--secondary secondary-btn avatar-upload"
                                  >
                                    Choose image
                                    <input
                                      type="file"
                                      accept="image/jpeg,image/png,image/webp,image/avif"
                                      onchange={selectAvatar}
                                      data-od-id="choose-user-avatar"
                                    />
                                  </label>
                                  <button
                                    class="ui-button ui-button--danger background-reset"
                                    type="button"
                                    onclick={resetAvatar}
                                    data-od-id="remove-user-avatar"
                                    >Remove</button
                                  >
                                </div>
                              </div>

                              <div class="settings-field-grid">
                                <label
                                  class="settings-field"
                                  for="settings-name"
                                >
                                  <span>Display name</span>
                                  <input
                                    id="settings-name"
                                    class="text-input"
                                    bind:value={settingsDisplayName}
                                    maxlength="60"
                                    required
                                  />
                                </label>
                                <label
                                  class="settings-field"
                                  for="settings-email"
                                >
                                  <span>Email address</span>
                                  <input
                                    id="settings-email"
                                    class="text-input"
                                    type="email"
                                    value={dashboard.user.email}
                                    readonly
                                    aria-describedby="settings-email-note"
                                  />
                                  <small id="settings-email-note">
                                    This is the account identifier and cannot be
                                    changed from Pandan.
                                  </small>
                                </label>
                              </div>

                              <div
                                class="settings-method-summary"
                                data-od-id="account-sign-in-method"
                              >
                                <div>
                                  <p class="widget-kicker">
                                    [ SIGN-IN METHOD ]
                                  </p>
                                  <strong>
                                    {#if !authConfig.password_login_enabled && authConfig.oidc_enabled}
                                      {authConfig.oidc_provider_name ??
                                        "Single sign-on"}
                                    {:else if authConfig.oidc_enabled}
                                      Password or {authConfig.oidc_provider_name ??
                                        "single sign-on"}
                                    {:else}
                                      Email and password
                                    {/if}
                                  </strong>
                                </div>
                                <p>
                                  {#if !authConfig.password_login_enabled && authConfig.oidc_enabled}
                                    This instance uses OIDC. Password access is
                                    disabled, so credentials are managed by the
                                    identity provider.
                                  {:else if authConfig.oidc_enabled}
                                    This instance accepts password access and
                                    OIDC. Your email remains the shared account
                                    identifier.
                                  {:else}
                                    This instance uses password access.
                                    Credentials are verified by the Pandan
                                    server.
                                  {/if}
                                </p>
                              </div>

                              {#if settingsError}
                                <p class="form-error" role="alert">
                                  {settingsError}
                                </p>
                              {/if}

                              <div class="settings-surface-actions">
                                <button
                                  class="ui-button ui-button--primary"
                                  type="submit"
                                  disabled={savingSettings}
                                  data-od-id="save-user-settings"
                                >
                                  {savingSettings
                                    ? "Saving…"
                                    : "Save user settings"}
                                </button>
                              </div>
                            </section>
                          </form>
                          <JellyfinSettings mode="account" />
                        </div>
                      {:else if settingsCategory === "sessions"}
                        <section
                          class="settings-surface session-settings"
                          aria-labelledby="active-sessions-heading"
                          data-od-id="sessions-settings"
                        >
                          <div class="settings-surface-heading">
                            <div>
                              <p class="widget-kicker">[ ACCOUNT SESSIONS ]</p>
                              <h4 id="active-sessions-heading">
                                Active browser sessions
                              </h4>
                            </div>
                            <span class="session-status">
                              {accountSessions.length}
                              {accountSessions.length === 1
                                ? " session"
                                : " sessions"}
                            </span>
                          </div>
                          <p class="settings-supporting-copy">
                            Each row uses the last user agent and client IP
                            Pandan observed for that session. Ending one revokes
                            its server-side token immediately.
                          </p>

                          {#if sessionsError}
                            <p class="form-error" role="alert">
                              {sessionsError}
                            </p>
                          {/if}

                          {#if loadingSessions}
                            <p class="settings-supporting-copy" role="status">
                              Loading active sessions…
                            </p>
                          {:else if sessionsError && accountSessions.length === 0}
                            <div class="settings-surface-actions">
                              <button
                                class="ui-button ui-button--secondary"
                                type="button"
                                onclick={loadSessions}
                                data-od-id="retry-session-list"
                              >
                                Retry
                              </button>
                            </div>
                          {:else if accountSessions.length === 0}
                            <p class="settings-supporting-copy">
                              No active sessions were found for this account.
                            </p>
                          {:else}
                            <div
                              class="session-list"
                              role="list"
                              aria-label="Active sessions"
                            >
                              {#each accountSessions as session (session.id)}
                                <article
                                  class="session-entry"
                                  class:is-current={session.is_current}
                                  role="listitem"
                                  aria-labelledby={`session-heading-${session.id}`}
                                  data-od-id={`session-${session.id}`}
                                >
                                  <header class="session-entry-heading">
                                    <div>
                                      <strong
                                        id={`session-heading-${session.id}`}
                                      >
                                        {session.is_current
                                          ? "Current session"
                                          : "Active session"}
                                      </strong>
                                      <small>
                                        {session.is_current
                                          ? "This browser"
                                          : "Recorded browser session"}
                                      </small>
                                    </div>
                                    <span class="session-status">
                                      {session.is_current
                                        ? "Current"
                                        : "Active"}
                                    </span>
                                  </header>

                                  <dl class="session-details">
                                    <div>
                                      <dt>User agent</dt>
                                      <dd>
                                        {session.user_agent || "Unavailable"}
                                      </dd>
                                    </div>
                                    <div>
                                      <dt>IP address</dt>
                                      <dd>
                                        {session.ip_address || "Unavailable"}
                                      </dd>
                                    </div>
                                  </dl>

                                  <footer class="session-entry-footer">
                                    <button
                                      class="ui-button ui-button--danger"
                                      type="button"
                                      disabled={endingSessionId !== ""}
                                      onclick={() => endBrowserSession(session)}
                                      data-od-id={session.is_current
                                        ? "sign-out-current-session"
                                        : `force-sign-out-${session.id}`}
                                    >
                                      {endingSessionId === session.id
                                        ? "Signing out…"
                                        : session.is_current
                                          ? "Sign out this session"
                                          : "Force sign out"}
                                    </button>
                                  </footer>
                                </article>
                              {/each}
                            </div>
                          {/if}
                        </section>
                      {:else if settingsCategory === "data-management"}
                        <section
                          class="settings-surface data-management-settings"
                          aria-labelledby="data-management-heading"
                          data-od-id="data-management-settings"
                        >
                          <div class="settings-surface-heading">
                            <div>
                              <p class="widget-kicker">
                                [ DESTRUCTIVE ACTIONS ]
                              </p>
                              <h4 id="data-management-heading">
                                Delete account content
                              </h4>
                            </div>
                            <span>Permanent</span>
                          </div>
                          <div class="destructive-notice">
                            <Trash2
                              size={17}
                              strokeWidth={1.8}
                              aria-hidden="true"
                            />
                            <p>
                              Deletions cannot be undone. The first press arms
                              one content area; a second press confirms it.
                            </p>
                          </div>
                          {#if destructiveError}
                            <p class="form-error" role="alert">
                              {destructiveError}
                            </p>
                          {/if}
                          <div class="destructive-list">
                            {#each destructiveContentActions as action (action.scope)}
                              <article
                                data-od-id={`delete-${action.scope}-content`}
                              >
                                <div>
                                  <strong>{action.title}</strong>
                                  <small>{action.description}</small>
                                </div>
                                <button
                                  class={[
                                    "ui-button",
                                    "ui-button--danger",
                                    pendingContentDeletion === action.scope &&
                                      "confirm",
                                  ]}
                                  type="button"
                                  disabled={deletingContentScope !== null}
                                  onclick={() => removeContentArea(action)}
                                >
                                  {deletingContentScope === action.scope
                                    ? "Deleting…"
                                    : pendingContentDeletion === action.scope
                                      ? "Confirm delete"
                                      : "Delete"}
                                </button>
                              </article>
                            {/each}
                          </div>
                        </section>
                      {:else if settingsCategory === "instance-settings" && dashboard.user.role === "administrator"}
                        <div class="settings-section-stack">
                          <BrandingSettings
                            branding={authConfig}
                            onSaved={applyInstanceBranding}
                            onToast={showToast}
                          />
                          <section
                            class="authentication-policy"
                            aria-labelledby="authentication-policy-title"
                            data-od-id="authentication-policy"
                          >
                            <div class="authentication-policy-heading">
                              <div>
                                <p class="widget-kicker">
                                  [ AUTHENTICATION POLICY ]
                                </p>
                                <h4 id="authentication-policy-title">
                                  Account access
                                </h4>
                              </div>
                              <span>
                                {authConfig.oidc_enabled
                                  ? "OIDC ready"
                                  : "OIDC unavailable"}
                              </span>
                            </div>

                            <div class="authentication-policy-row">
                              <span>
                                <strong id="password-login-label">
                                  Password login
                                </strong>
                                <small id="password-login-description">
                                  Allow existing accounts to sign in with email
                                  and password.
                                </small>
                              </span>
                              <button
                                class="ui-toggle-button authentication-policy-toggle"
                                type="button"
                                aria-pressed={passwordLoginEnabled}
                                aria-labelledby="password-login-label"
                                aria-describedby="password-login-description"
                                disabled={loadingUsers ||
                                  !authConfig.oidc_enabled ||
                                  savingAuthenticationSettings}
                                onclick={() =>
                                  (passwordLoginEnabled =
                                    !passwordLoginEnabled)}
                                data-od-id="password-login-enabled"
                              >
                                <span
                                  class="ui-toggle-indicator"
                                  aria-hidden="true"
                                ></span>
                              </button>
                            </div>
                            <div class="authentication-policy-row">
                              <span>
                                <strong id="password-registration-label">
                                  Password registration
                                </strong>
                                <small id="password-registration-description">
                                  Allow visitors to create password-based
                                  accounts.
                                </small>
                              </span>
                              <button
                                class="ui-toggle-button authentication-policy-toggle"
                                type="button"
                                aria-pressed={passwordRegistrationEnabled}
                                aria-labelledby="password-registration-label"
                                aria-describedby="password-registration-description"
                                disabled={loadingUsers ||
                                  savingAuthenticationSettings}
                                onclick={() =>
                                  (passwordRegistrationEnabled =
                                    !passwordRegistrationEnabled)}
                                data-od-id="password-registration-enabled"
                              >
                                <span
                                  class="ui-toggle-indicator"
                                  aria-hidden="true"
                                ></span>
                              </button>
                            </div>
                            <div class="authentication-policy-row">
                              <span>
                                <strong id="oidc-registration-label">
                                  OIDC registration
                                </strong>
                                <small id="oidc-registration-description">
                                  Allow verified OIDC identities to create new
                                  accounts. Existing users can still sign in.
                                </small>
                              </span>
                              <button
                                class="ui-toggle-button authentication-policy-toggle"
                                type="button"
                                aria-pressed={oidcRegistrationEnabled}
                                aria-labelledby="oidc-registration-label"
                                aria-describedby="oidc-registration-description"
                                disabled={loadingUsers ||
                                  !authConfig.oidc_enabled ||
                                  savingAuthenticationSettings}
                                onclick={() =>
                                  (oidcRegistrationEnabled =
                                    !oidcRegistrationEnabled)}
                                data-od-id="oidc-registration-enabled"
                              >
                                <span
                                  class="ui-toggle-indicator"
                                  aria-hidden="true"
                                ></span>
                              </button>
                            </div>
                            {#if !authConfig.oidc_enabled}
                              <p class="authentication-policy-help">
                                Configure OIDC before disabling password login
                                or changing OIDC registration.
                              </p>
                            {/if}
                            {#if adminError}
                              <p
                                class="form-error settings-inline-error"
                                role="alert"
                              >
                                {adminError}
                              </p>
                            {/if}
                            <div class="authentication-policy-actions">
                              <button
                                class="ui-button ui-button--primary"
                                type="button"
                                disabled={loadingUsers ||
                                  savingAuthenticationSettings}
                                onclick={() =>
                                  void saveAuthenticationSettings()}
                                data-od-id="save-authentication-settings"
                              >
                                {savingAuthenticationSettings
                                  ? "Saving…"
                                  : "Save access settings"}
                              </button>
                            </div>
                          </section>

                          <section
                            class="settings-background-section"
                            aria-labelledby="login-background-heading"
                            data-od-id="instance-login-background"
                          >
                            <div class="settings-subsection-heading">
                              <p class="widget-kicker">
                                [ APPEARANCE / INSTANCE ]
                              </p>
                              <h4 id="login-background-heading">
                                Login background
                              </h4>
                              <p>
                                Manage the public background shown before
                                authentication. This never changes a member's
                                Main background.
                              </p>
                            </div>
                            <BackgroundSettings
                              slot="login"
                              appearance={dashboard.appearance}
                              {authConfig}
                              revision={wallpaperRevisions.login}
                              onMainSaved={applyMainAppearance}
                              onLoginSaved={applyLoginAppearance}
                              onRevision={refreshSettingsWallpaper}
                              onOpenWalls={openWallsFromAppearance}
                              onToast={showToast}
                            />
                          </section>
                        </div>
                      {:else if settingsCategory === "network-settings" && dashboard.user.role === "administrator"}
                        <div class="settings-section-stack">
                          <JellyfinSettings mode="admin" />
                          <OllamaSettings />
                          <NetworkAccessSettings />
                        </div>
                      {:else if settingsCategory === "logs" && dashboard.user.role === "administrator"}
                        <LazyPage
                          page={import("#lib/LogsSettings.svelte")}
                          props={{}}
                        />
                      {:else if settingsCategory === "user-management" && dashboard.user.role === "administrator"}
                        <section
                          class="settings-surface user-management-settings"
                          aria-labelledby="user-management-heading"
                          data-od-id="user-management-settings"
                        >
                          <div class="settings-surface-heading">
                            <div>
                              <p class="widget-kicker">[ USER DIRECTORY ]</p>
                              <h4 id="user-management-heading">
                                {managedUsers.length} users · {administratorCount}
                                administrators
                              </h4>
                            </div>
                            <span>Instance scoped</span>
                          </div>
                          <div class="admin-directory-note">
                            <p>
                              Role changes apply immediately. Your own
                              administrator account is locked here to protect
                              access.
                            </p>
                          </div>

                          {#if adminError}
                            <p class="form-error" role="alert">{adminError}</p>
                          {/if}

                          {#if loadingUsers}
                            <div class="admin-loading" role="status">
                              <span class="sr-only"
                                >Loading user directory…</span
                              >
                              {#each [1, 2, 3] as row (row)}
                                <span
                                  class="admin-loading-row"
                                  aria-hidden="true"
                                ></span>
                              {/each}
                            </div>
                          {:else}
                            <div class="admin-user-list">
                              {#each managedUsers as user (user.id)}
                                <article
                                  class="admin-user-row"
                                  data-od-id={`managed-user-${user.id}`}
                                >
                                  <div class="admin-avatar" aria-hidden="true">
                                    {memberInitials(user)}
                                  </div>
                                  <div class="admin-user-copy">
                                    <div class="admin-user-name">
                                      <strong>{user.display_name}</strong>
                                      {#if user.id === dashboard.user.id}
                                        <span class="you-badge">You</span>
                                      {/if}
                                    </div>
                                    <span>{user.email}</span>
                                    <small
                                      >Joined {memberSince(
                                        user.created_at,
                                      )}</small
                                    >
                                    <small
                                      data-od-id={`user-last-login-${user.id}`}
                                    >
                                      Last login {lastLogin(user.last_login_at)}
                                    </small>
                                  </div>
                                  <div class="admin-user-controls">
                                    <label
                                      class="sr-only"
                                      for={`role-${user.id}`}
                                    >
                                      Role for {user.display_name}
                                    </label>
                                    <div class="role-select-wrap">
                                      <select
                                        id={`role-${user.id}`}
                                        class="select-input role-select"
                                        value={user.role}
                                        disabled={user.id ===
                                          dashboard.user.id ||
                                          mutatingUserId !== ""}
                                        onchange={(event) =>
                                          handleRoleChange(event, user)}
                                        data-od-id={`user-role-${user.id}`}
                                      >
                                        <option value="member">Member</option>
                                        <option value="administrator">
                                          Admin
                                        </option>
                                      </select>
                                    </div>
                                    <button
                                      class="ui-button ui-button--danger remove-user-btn"
                                      type="button"
                                      disabled={user.id === dashboard.user.id ||
                                        mutatingUserId !== ""}
                                      aria-label={`Remove ${user.display_name}`}
                                      onclick={() =>
                                        (pendingRemovalId = user.id)}
                                      data-od-id={`remove-user-${user.id}`}
                                    >
                                      Remove
                                    </button>
                                  </div>
                                  {#if pendingRemovalId === user.id}
                                    <div
                                      class="remove-confirmation"
                                      data-od-id={`remove-confirmation-${user.id}`}
                                    >
                                      <p>
                                        <strong
                                          >Remove {user.display_name}?</strong
                                        >
                                        <span>
                                          Their dashboard, settings, and active
                                          sessions will be deleted.
                                        </span>
                                      </p>
                                      <div>
                                        <button
                                          class="ui-button ui-button--secondary secondary-btn"
                                          type="button"
                                          onclick={() =>
                                            (pendingRemovalId = "")}
                                        >
                                          Keep account
                                        </button>
                                        <button
                                          class="ui-button ui-button--danger remove-user-btn confirm-remove"
                                          type="button"
                                          disabled={mutatingUserId !== ""}
                                          onclick={() =>
                                            removeManagedUser(user)}
                                        >
                                          {mutatingUserId === user.id
                                            ? "Removing…"
                                            : "Confirm removal"}
                                        </button>
                                      </div>
                                    </div>
                                  {/if}
                                </article>
                              {:else}
                                <p class="empty-state roomy">
                                  No user accounts found.
                                </p>
                              {/each}
                            </div>
                          {/if}
                        </section>
                      {/if}
                    </div>
                  {/key}
                </div>
              </div>
            </section>
          {:else if activeSection === "notifications"}
            {#key ntfyFocusedNotificationId}
              <LazyPage
                page={import("#lib/NtfyPage.svelte")}
                props={{
                  focusNotificationId: ntfyFocusedNotificationId,
                  onConfigurationChanged: () => (ntfyRevision += 1),
                }}
              />
            {/key}
          {:else if activeSection === "trading"}
            <LazyPage page={import("#lib/TradingPage.svelte")} props={{}} />
          {:else if activeEmbeddedPage}
            <EmbeddedPage
              page={activeEmbeddedPage}
              reloadToken={embeddedPageReloadToken}
            />
          {/if}
        </div>
      {/key}
    </main>
  </div>

  <!--
    The player lives in the shell, outside the `{#if activeSection}` chain above.
    An audio element owned by a product page would be destroyed the moment
    someone navigated to another section, cutting playback off mid-stream.
  -->
  <audio
    bind:this={podcastAudio}
    preload="metadata"
    onplay={() => podcastPlayer.handlePlay()}
    onpause={() => podcastPlayer.handlePause()}
    onloadedmetadata={() => podcastPlayer.handleLoadedMetadata()}
    ondurationchange={() => podcastPlayer.handleDurationChange()}
    ontimeupdate={() => podcastPlayer.handleTimeUpdate()}
    onwaiting={() => podcastPlayer.handleWaiting()}
    onplaying={() => podcastPlayer.handlePlaying()}
    onerror={() => podcastPlayer.handleError()}
    onended={() => podcastPlayer.handleEnded()}
  ></audio>

  {#if podcastPlayer.source}
    <div class="podcast-player-bar" data-od-id="audio-player">
      <div class="podcast-player-transport">
        <button
          class="ui-button ui-button--ghost ui-button--icon"
          type="button"
          data-tip={podcastPlayer.source === "jellyfin"
            ? "Previous track"
            : podcastPlayer.source === "download"
              ? "Restart audio"
              : "Previous episode"}
          aria-label={podcastPlayer.hasPrevious
            ? podcastPlayer.source === "jellyfin"
              ? "Play the previous track"
              : "Play the previous episode"
            : podcastPlayer.source === "jellyfin"
              ? "Restart this track"
              : podcastPlayer.source === "download"
                ? "Restart this downloaded audio"
                : "Restart this episode"}
          onclick={() => podcastPlayer.playPrevious()}
        >
          <SkipBack size={16} strokeWidth={1.9} />
        </button>
        {#if podcastPlayer.source === "podcast"}
          <button
            class="ui-button ui-button--ghost ui-button--icon"
            type="button"
            data-tip={`Back ${SKIP_BACK_SECONDS}s`}
            aria-label={`Skip back ${SKIP_BACK_SECONDS} seconds`}
            onclick={() => podcastPlayer.skip(-SKIP_BACK_SECONDS)}
          >
            <RotateCcw size={16} strokeWidth={1.9} />
          </button>
        {/if}
        <button
          class="ui-button ui-button--primary ui-button--icon"
          type="button"
          data-tip={podcastPlayer.playing ? "Pause" : "Play"}
          aria-label={podcastPlayer.playing ? "Pause playback" : "Play"}
          onclick={() => podcastPlayer.toggle()}
        >
          {#if podcastPlayer.playing}
            <Pause size={17} strokeWidth={2} />
          {:else}
            <Play size={17} strokeWidth={2} />
          {/if}
        </button>
        {#if podcastPlayer.source === "podcast"}
          <button
            class="ui-button ui-button--ghost ui-button--icon"
            type="button"
            data-tip={`Forward ${SKIP_FORWARD_SECONDS}s`}
            aria-label={`Skip forward ${SKIP_FORWARD_SECONDS} seconds`}
            onclick={() => podcastPlayer.skip(SKIP_FORWARD_SECONDS)}
          >
            <RotateCw size={16} strokeWidth={1.9} />
          </button>
        {/if}
        <button
          class="ui-button ui-button--ghost ui-button--icon"
          type="button"
          data-tip={podcastPlayer.source === "jellyfin"
            ? "Next track"
            : podcastPlayer.source === "download"
              ? "No queued audio"
              : "Next episode"}
          aria-label={podcastPlayer.source === "jellyfin"
            ? "Play the next queued track"
            : podcastPlayer.source === "download"
              ? "No downloaded audio is queued"
              : "Play the next queued episode"}
          disabled={!podcastPlayer.hasNext}
          onclick={() => podcastPlayer.playNext()}
        >
          <SkipForward size={16} strokeWidth={1.9} />
        </button>
      </div>

      <div class="podcast-player-meta">
        <strong>{podcastPlayer.title}</strong>
        {#if podcastPlayer.error}
          <small class="podcast-player-error" role="alert"
            >{podcastPlayer.error}</small
          >
        {:else}
          <small>{podcastPlayer.subtitle}</small>
        {/if}
      </div>

      <label class="podcast-player-scrub">
        <span class="podcast-player-time"
          >{formatPlaybackTime(podcastPlayer.currentTime)}</span
        >
        <input
          type="range"
          min="0"
          max={Math.max(podcastPlayer.duration, 1)}
          step="1"
          value={podcastPlayer.currentTime}
          aria-label={podcastPlayer.source === "jellyfin"
            ? "Seek within the track"
            : podcastPlayer.source === "download"
              ? "Seek within the downloaded audio"
              : "Seek within the episode"}
          oninput={(event) =>
            podcastPlayer.seek(Number(event.currentTarget.value))}
        />
        <span class="podcast-player-time"
          >{formatPlaybackTime(podcastPlayer.duration)}</span
        >
      </label>

      <div class="podcast-player-volume" bind:this={podcastVolumeControl}>
        <button
          class="ui-button ui-button--ghost ui-button--icon"
          type="button"
          data-tip="Volume"
          aria-label={`Volume, ${Math.round(podcastPlayer.effectiveVolume * 100)} percent`}
          aria-expanded={podcastVolumeOpen}
          aria-controls="podcast-volume-panel"
          onclick={() => (podcastVolumeOpen = !podcastVolumeOpen)}
        >
          {#if podcastPlayer.effectiveVolume === 0}
            <VolumeOff size={16} strokeWidth={1.9} />
          {:else if podcastPlayer.effectiveVolume < 0.5}
            <Volume1 size={16} strokeWidth={1.9} />
          {:else}
            <Volume2 size={16} strokeWidth={1.9} />
          {/if}
        </button>
        <div
          class="podcast-player-volume-panel"
          id="podcast-volume-panel"
          aria-hidden={!podcastVolumeOpen}
          inert={!podcastVolumeOpen}
          {@attach motionPopover(podcastVolumeOpen)}
        >
          <button
            class="ui-button ui-button--ghost ui-button--icon"
            type="button"
            aria-pressed={podcastPlayer.muted}
            aria-label={podcastPlayer.muted ? "Unmute" : "Mute"}
            onclick={() => podcastPlayer.toggleMuted()}
          >
            {#if podcastPlayer.effectiveVolume === 0}
              <VolumeOff size={15} strokeWidth={1.9} />
            {:else}
              <Volume2 size={15} strokeWidth={1.9} />
            {/if}
          </button>
          <input
            type="range"
            list="podcast-volume-marks"
            min="0"
            max={MAX_PLAYBACK_VOLUME}
            step="0.05"
            value={podcastPlayer.effectiveVolume}
            aria-label="Playback volume"
            aria-valuetext={`${Math.round(podcastPlayer.effectiveVolume * 100)} percent`}
            oninput={(event) =>
              podcastPlayer.setVolume(Number(event.currentTarget.value))}
          />
          <datalist id="podcast-volume-marks">
            <option value="1" label="100%"></option>
          </datalist>
          <span
            class="podcast-player-time"
            class:is-boosted={podcastPlayer.effectiveVolume > 1}
          >
            {Math.round(podcastPlayer.effectiveVolume * 100)}%
          </span>
        </div>
      </div>

      <AudioVisualizationControl />

      <label class="podcast-player-rate" data-tip="Playback speed">
        <span class="visually-hidden-label">Playback speed</span>
        <select
          value={podcastPlayer.playbackRate}
          onchange={(event) =>
            savePlaybackRate(Number(event.currentTarget.value))}
        >
          {#each [0.75, 1, 1.25, 1.5, 1.75, 2] as rate (rate)}
            <option value={rate}>{rate}&#215;</option>
          {/each}
        </select>
      </label>

      <button
        class="ui-button ui-button--ghost ui-button--icon podcast-player-close"
        type="button"
        data-tip="Close player"
        aria-label="Close the player"
        onclick={() => podcastPlayer.close()}
      >
        <X size={16} strokeWidth={1.9} />
      </button>
    </div>
  {/if}

  <div
    class={[
      "toast",
      toastPlacement === "bottom-right" && "toast--bottom-right",
      toastNotification && "toast--notification",
      toastVisible && "show",
    ]}
    role="status"
    aria-live="polite"
  >
    {#if toastNotification}
      <button
        class="toast-notification-link"
        type="button"
        aria-label={`Open notification: ${toastNotification.notification.title || "New notification"}`}
        onclick={openToastNotification}
        data-od-id="open-toast-notification"
      ></button>
      <NtfyPriority priority={toastNotification.notification.priority} />
      <div class="toast-notification-copy">
        <div class="toast-notification-meta">
          <span>{toastNotification.notification.topic_label}</span>
          {#if toastNotification.count > 1}
            <span>+{toastNotification.count - 1} more</span>
          {/if}
        </div>
        <strong
          >{toastNotification.notification.title || "New notification"}</strong
        >
        <p>
          {toastNotification.notification.message ||
            "No additional details were provided."}
        </p>
      </div>
    {:else}
      <span>{toastMessage}</span>
    {/if}
  </div>

  <dialog
    class={["focus-session-dialog", focusLeaving && "is-leaving"]}
    {@attach captureFocusDialog}
    aria-labelledby="focus-session-target"
    oncancel={(event) => {
      event.preventDefault();
      if (focusSettingsOpen) {
        focusSettingsOpen = false;
      } else {
        endFocusSession();
      }
    }}
    data-od-id="focus-session-overlay"
  >
    <div class="focus-session-shell">
      <div class="focus-session-burst" aria-hidden="true">
        <PrismaticBurst
          intensity={burstIntensity}
          speed={burstSpeed}
          animationType="hover"
          colors={focusBurstColors}
          distort={burstDistort}
          paused={burstPaused}
          hoverDampness={burstHoverDampness}
          rayCount={burstRayCount}
          mixBlendMode="screen"
        />
      </div>
      <header class="focus-session-header">
        <div>
          <span>[ FOCUS.SESSION ]</span>
          <small>{focusSessionStatus}</small>
        </div>
        <div class="focus-session-header-actions">
          <button
            type="button"
            aria-label={focusSettingsOpen
              ? "Close focus visual settings"
              : "Open focus visual settings"}
            aria-controls="focus-visual-settings"
            aria-expanded={focusSettingsOpen}
            onclick={() => (focusSettingsOpen = !focusSettingsOpen)}
            data-od-id="focus-visual-settings-toggle"
          >
            <Settings size={18} strokeWidth={1.8} aria-hidden="true" />
          </button>
          <button
            type="button"
            aria-label="End focus session"
            onclick={endFocusSession}
          >
            <X size={18} strokeWidth={1.8} aria-hidden="true" />
          </button>
        </div>
      </header>

      <main class="focus-session-content">
        <p>Focus target</p>
        <h2 id="focus-session-target">{focusSubject}</h2>
        <time
          datetime={`PT${focusRemainingSeconds}S`}
          aria-live="polite"
          aria-atomic="true">{focusTimeLabel}</time
        >
        <div
          class="focus-session-progress"
          aria-label={`${Math.round(focusProgress)} percent complete`}
          role="progressbar"
          aria-valuemin="0"
          aria-valuemax="100"
          aria-valuenow={Math.round(focusProgress)}
          style:--focus-progress={`${focusProgress}%`}
        >
          <i></i>
        </div>
        <span>{focusDurationMinutes} minute session</span>
      </main>

      <div
        class="focus-settings-disclosure"
        aria-hidden={!focusSettingsOpen}
        inert={!focusSettingsOpen}
        {@attach motionDisclosure(focusSettingsOpen, { duration: 0.24 })}
      >
        <section
          id="focus-visual-settings"
          class="focus-settings-panel"
          aria-label="Focus visual settings"
          data-od-id="focus-visual-settings"
        >
          <header class="focus-settings-heading">
            <div>
              <span>[ VISUAL.SETTINGS ]</span>
              <strong>Focus atmosphere</strong>
            </div>
            <button type="button" onclick={resetBurstControls}>Reset</button>
          </header>

          <div class="focus-settings-grid">
            <label>
              <span>Intensity <output>{burstIntensity.toFixed(1)}</output></span
              >
              <input
                type="range"
                min="0.5"
                max="4"
                step="0.1"
                bind:value={burstIntensity}
              />
            </label>

            <label>
              <span>Speed <output>{burstSpeed.toFixed(2)}</output></span>
              <input
                type="range"
                min="0"
                max="1.5"
                step="0.05"
                bind:value={burstSpeed}
              />
            </label>

            <label>
              <span>Distort <output>{burstDistort.toFixed(1)}</output></span>
              <input
                type="range"
                min="0"
                max="10"
                step="0.1"
                bind:value={burstDistort}
              />
            </label>

            <label>
              <span
                >Hover dampness
                <output>{burstHoverDampness.toFixed(2)}</output></span
              >
              <input
                type="range"
                min="0"
                max="1"
                step="0.05"
                bind:value={burstHoverDampness}
              />
            </label>

            <label>
              <span>Ray count <output>{burstRayCount}</output></span>
              <input
                type="range"
                min="0"
                max="48"
                step="1"
                bind:value={burstRayCount}
              />
            </label>

            <button
              class="ui-toggle-button focus-burst-pause"
              type="button"
              aria-pressed={burstPaused}
              onclick={() => (burstPaused = !burstPaused)}
            >
              <span class="ui-toggle-indicator" aria-hidden="true"
                >{#if burstPaused}<Check size={13} />{/if}</span
              >
              <span>Pause atmosphere</span>
            </button>
          </div>
        </section>
      </div>

      <footer class="focus-session-footer">
        <span>Esc ends session</span>
        <div>
          <button
            class="ui-button ui-button--primary focus-session-primary"
            type="button"
            onclick={toggleFocusTimer}
          >
            {#if focusRemainingSeconds <= 0}
              <RotateCcw size={17} strokeWidth={1.8} aria-hidden="true" />
              Restart
            {:else if focusRunning}
              <Pause size={17} strokeWidth={1.8} aria-hidden="true" />
              Pause
            {:else}
              <Play size={17} strokeWidth={1.8} aria-hidden="true" />
              Resume
            {/if}
          </button>
          <button
            class="ui-button ui-button--secondary focus-session-secondary"
            type="button"
            onclick={endFocusSession}
          >
            End session
          </button>
        </div>
      </footer>
    </div>
  </dialog>

  <dialog
    class="command-dialog"
    {@attach captureCommandDialog}
    onclose={() => {
      commandQuery = "";
      commandIndex = 0;
    }}
    onclick={(event) => event.target === commandDialog && commandDialog.close()}
    data-od-id="command-dialog"
  >
    <div class="dialog-head">
      <Search size={19} strokeWidth={1.8} aria-hidden="true" />
      <label class="sr-only" for="command-search">Filter pages</label>
      <input
        id="command-search"
        class="command-search-input"
        type="search"
        placeholder="Type a page or command..."
        autocomplete="off"
        spellcheck="false"
        bind:value={commandQuery}
        oninput={() => (commandIndex = 0)}
        onkeydown={handleCommandSearchKeydown}
        {@attach captureCommandSearchInput}
        data-od-id="command-search-input"
      />
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        aria-label="Close command menu"
        onclick={() => commandDialog?.close()}
        ><X size={18} strokeWidth={1.8} aria-hidden="true" /></button
      >
    </div>
    <div class="command-list overlay-scroll-region">
      {#if !hasLocalCommandMatches}
        <div class="command-empty" role="status">
          <span>[ NO MATCHES ]</span>
          <p>
            Nothing on this instance matches. Try Dashboard, Tasks, RSS, or
            another page name — or search the web below.
          </p>
        </div>
      {/if}
      {#each commandGroups as entry (entry.group)}
        <div class="command-group">
          <p class="command-group-label">[ {entry.group} ]</p>
          {#if entry.group === "WEB"}
            <label class="sr-only" for="command-search-engine"
              >Search engine</label
            >
            <select
              id="command-search-engine"
              class="command-group-engine"
              value={searchEngine}
              onchange={selectSearchEngine}
              aria-label="Search engine"
            >
              {#each searchEngines as engine (engine.id)}
                <option value={engine.id}>{engine.label}</option>
              {/each}
            </select>
          {/if}
        </div>
        {#each entry.items as item (item.id)}
          <button
            class="command-option"
            class:is-active={commandResults[commandIndex]?.id === item.id}
            type="button"
            onclick={() => runCommand(item)}
            onmouseenter={() =>
              (commandIndex = commandResults.findIndex(
                (result) => result.id === item.id,
              ))}
            ><span>{item.label}</span><span class="keycap">{item.hint}</span
            ></button
          >
        {/each}
      {/each}
    </div>
  </dialog>

  <dialog
    class="settings-dialog task-completion-dialog"
    {@attach captureTaskCompletionDialog}
    onclose={resetTaskCompletionDialog}
    onclick={(event) =>
      !savingTaskCompletion &&
      event.target === taskCompletionDialog &&
      taskCompletionDialog.close()}
    data-od-id="task-completion-dialog"
  >
    <div class="settings-heading task-editor-heading">
      <div>
        <span>[ TASK.CHECK ]</span>
        <h2>
          {taskCompletionTarget?.completed
            ? "Change completion date"
            : "Check task on a date"}
        </h2>
        <p>
          {taskCompletionTarget?.repeat_rule === "none"
            ? "Record the calendar date when this task was completed."
            : "Record this completion and move the task to its next due date."}
        </p>
      </div>
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        type="button"
        disabled={savingTaskCompletion}
        aria-label="Close completion date"
        onclick={() => taskCompletionDialog?.close()}
      >
        <X size={18} strokeWidth={1.8} aria-hidden="true" />
      </button>
    </div>
    <form
      class="task-completion-form"
      onsubmit={saveTaskCompletion}
      data-od-id="task-completion-form"
    >
      <div class="task-completion-body">
        <label for="task-completion-date">Completion date</label>
        <PandanDatePicker
          id="task-completion-date"
          ariaLabel="Task completion date"
          bind:value={taskCompletionDate}
          required
          disabled={savingTaskCompletion}
          odId="task-completion-date"
        />
        {#if taskCompletionTarget?.last_completed_on}
          <small>
            Last recorded {formatTaskDate(
              taskCompletionTarget.last_completed_on,
            )}
          </small>
        {/if}
        {#if taskCompletionError}
          <p class="form-error" role="alert">{taskCompletionError}</p>
        {/if}
      </div>
      <div class="task-editor-actions">
        <button
          class="ui-button ui-button--secondary"
          type="button"
          disabled={savingTaskCompletion}
          onclick={() => taskCompletionDialog?.close()}
        >
          Cancel
        </button>
        <button
          class="ui-button ui-button--primary primary-btn"
          type="submit"
          disabled={savingTaskCompletion || !taskCompletionDate}
          data-od-id="save-task-completion"
        >
          {savingTaskCompletion
            ? "Saving…"
            : taskCompletionTarget?.completed
              ? "Save date"
              : "Check task"}
        </button>
      </div>
    </form>
  </dialog>

  <dialog
    class="settings-dialog task-editor-dialog"
    {@attach captureTaskEditorDialog}
    onclose={resetTaskEditor}
    onclick={(event) =>
      event.target === taskEditorDialog && taskEditorDialog.close()}
    data-od-id="task-editor-dialog"
  >
    <div class="settings-heading task-editor-heading">
      <div>
        <span>[ TASK.EDITOR ]</span>
        <h2>{editingTaskId ? "Edit task" : "New task"}</h2>
        <p>
          {editingTaskId
            ? "Update the task details and schedule."
            : "Capture the work, then add only the structure it needs."}
        </p>
      </div>
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        type="button"
        aria-label="Close task editor"
        onclick={() => taskEditorDialog?.close()}
      >
        <X size={18} strokeWidth={1.8} aria-hidden="true" />
      </button>
    </div>

    <form
      class="task-editor-form"
      onsubmit={saveTask}
      data-od-id="task-editor-form"
    >
      <div class="task-editor-scroll">
        <div class="task-field task-field-wide">
          <label for="task-name">Name</label>
          <input
            id="task-name"
            class="text-input"
            bind:value={taskName}
            maxlength="180"
            placeholder="What needs to be done?"
            required
          />
        </div>

        <div class="task-field task-field-wide">
          <label for="task-description">Description</label>
          <textarea
            id="task-description"
            class="text-input task-description-input"
            bind:value={taskDescription}
            maxlength="4000"
            rows="4"
            placeholder="Add context, links, or a clear definition of done."
          ></textarea>
        </div>

        <div class="task-field">
          <label for="task-priority">Priority</label>
          <select
            id="task-priority"
            class="select-input"
            bind:value={taskPriority}
          >
            <option value="none">No priority</option>
            <option value="p1">P1 — Urgent</option>
            <option value="p2">P2 — High</option>
            <option value="p3">P3 — Medium</option>
            <option value="p4">P4 — Low</option>
          </select>
        </div>

        <div class="task-field">
          <label for="task-due-date">Due date</label>
          <PandanDatePicker
            id="task-due-date"
            ariaLabel="Task due date"
            bind:value={taskDueDate}
            compact
            odId="task-due-date"
          />
        </div>

        <div class="task-field task-field-wide">
          <label for="task-labels">Labels</label>
          <div class="input-with-icon">
            <Tag size={16} strokeWidth={1.8} aria-hidden="true" />
            <input
              id="task-labels"
              class="text-input"
              bind:value={taskLabels}
              placeholder="design, planning, personal"
            />
          </div>
          <small>Separate labels with commas. Up to 12 labels.</small>
        </div>

        <fieldset class="task-fieldset task-field-wide">
          <legend>
            <Repeat2 size={16} strokeWidth={1.8} aria-hidden="true" />
            Repeat
          </legend>
          <div class="task-repeat-grid">
            <div class="task-field">
              <label for="task-repeat-rule">Schedule</label>
              <select
                id="task-repeat-rule"
                class="select-input"
                bind:value={taskRepeatRule}
              >
                <option value="none">Does not repeat</option>
                <option value="daily">Daily</option>
                <option value="weekly">Weekly</option>
                <option value="monthly">Monthly</option>
                <option value="yearly">Yearly</option>
                <option value="custom">Custom</option>
              </select>
            </div>
            {#if taskRepeatRule === "custom"}
              <div class="task-field">
                <label for="task-repeat-interval">Every</label>
                <div class="repeat-interval-row">
                  <input
                    id="task-repeat-interval"
                    class="text-input"
                    type="number"
                    min="1"
                    max="365"
                    bind:value={taskRepeatInterval}
                  />
                  <select
                    class="select-input"
                    bind:value={taskRepeatUnit}
                    aria-label="Repeat unit"
                  >
                    <option value="days">Days</option>
                    <option value="weeks">Weeks</option>
                    <option value="months">Months</option>
                    <option value="years">Years</option>
                  </select>
                </div>
              </div>
            {/if}
            {#if taskRepeatRule !== "none"}
              <div class="task-field task-repeat-basis">
                <label for="task-reschedule-from">Reschedule from</label>
                <select
                  id="task-reschedule-from"
                  class="select-input"
                  bind:value={taskRescheduleFrom}
                >
                  <option value="due_date">Previous due date</option>
                  <option value="completion_date">Completion date</option>
                </select>
              </div>
            {/if}
          </div>
        </fieldset>

        <fieldset class="task-fieldset task-field-wide">
          <legend>
            <CheckSquare2 size={16} strokeWidth={1.8} aria-hidden="true" />
            Subtasks
          </legend>
          <div class="subtask-editor-list">
            {#each taskSubtasks as subtask, index (subtask.id ?? index)}
              <div class="subtask-editor-row">
                <button
                  class="ui-toggle-button subtask-editor-toggle"
                  type="button"
                  aria-pressed={subtask.completed}
                  aria-label={subtask.completed
                    ? `Mark subtask ${index + 1} incomplete`
                    : `Mark subtask ${index + 1} complete`}
                  onclick={() => (subtask.completed = !subtask.completed)}
                  ><span class="ui-toggle-indicator" aria-hidden="true"
                    >{#if subtask.completed}<Check size={13} />{/if}</span
                  ></button
                >
                <input
                  class="text-input"
                  bind:value={subtask.title}
                  maxlength="180"
                  placeholder={`Subtask ${index + 1}`}
                />
                <button
                  class="ui-button ui-button--danger ui-button--icon icon-button"
                  type="button"
                  aria-label={`Remove subtask ${index + 1}`}
                  onclick={() => removeSubtaskDraft(index)}
                >
                  <X size={16} strokeWidth={1.8} aria-hidden="true" />
                </button>
              </div>
            {:else}
              <p class="task-field-empty">No subtasks added.</p>
            {/each}
          </div>
          <button
            class="ui-button ui-button--secondary task-inline-action"
            type="button"
            onclick={addSubtaskDraft}
          >
            <Plus size={15} strokeWidth={1.8} aria-hidden="true" />
            Add subtask
          </button>
        </fieldset>

        <fieldset class="task-fieldset task-field-wide">
          <legend>
            <Paperclip size={16} strokeWidth={1.8} aria-hidden="true" />
            Attachments
          </legend>
          {#if taskAttachments.length}
            <div class="task-attachment-list">
              {#each taskAttachments as attachment (attachment.id)}
                <div class="task-attachment-row">
                  <button
                    class="task-attachment-download"
                    type="button"
                    onclick={() => downloadTaskAttachment(attachment)}
                  >
                    <span>{attachment.file_name}</span>
                    <small
                      >{Math.max(1, Math.round(attachment.byte_size / 1024))}
                      KB</small
                    >
                  </button>
                  <button
                    class="ui-button ui-button--danger ui-button--icon icon-button"
                    type="button"
                    aria-label={`Delete ${attachment.file_name}`}
                    onclick={() => removeTaskAttachment(attachment)}
                  >
                    <Trash2 size={15} strokeWidth={1.8} aria-hidden="true" />
                  </button>
                </div>
              {/each}
            </div>
          {/if}
          <label class="task-file-picker" for="task-attachments">
            <Paperclip size={16} strokeWidth={1.8} aria-hidden="true" />
            <span>
              {pendingTaskFiles.length
                ? `${pendingTaskFiles.length} file${
                    pendingTaskFiles.length === 1 ? "" : "s"
                  } selected`
                : "Choose files"}
            </span>
            <input
              id="task-attachments"
              type="file"
              multiple
              onchange={selectTaskAttachments}
            />
          </label>
          <small>Files are private to your account. Maximum 10 MB each.</small>
        </fieldset>

        {#if taskEditorError}
          <p class="form-error task-field-wide" role="alert">
            {taskEditorError}
          </p>
        {/if}
      </div>

      <div class="task-editor-actions task-field-wide">
        {#if editingTaskId}
          <button
            class="ui-button ui-button--danger task-delete-button"
            type="button"
            disabled={savingTask}
            onclick={removeCurrentTask}
          >
            <Trash2 size={16} strokeWidth={1.8} aria-hidden="true" />
            Delete task
          </button>
        {/if}
        <button
          class="ui-button ui-button--primary primary-btn"
          type="submit"
          disabled={savingTask}
          data-od-id="save-task"
        >
          {savingTask
            ? "Saving…"
            : editingTaskId
              ? "Save changes"
              : "Create task"}
        </button>
      </div>
    </form>
  </dialog>

  <dialog
    class="settings-dialog dashboard-template-dialog"
    {@attach captureDashboardTemplateDialog}
    oncancel={(event) => applyingDashboardTemplate && event.preventDefault()}
    onclose={() => (dashboardTemplateError = "")}
    onclick={(event) =>
      event.target === dashboardTemplateDialog &&
      !applyingDashboardTemplate &&
      dashboardTemplateDialog.close()}
    data-od-id="dashboard-template-dialog"
  >
    <div class="settings-heading">
      <div>
        <h2>Dashboard templates</h2>
        <p>Choose a starting layout for the twelve-column canvas.</p>
      </div>
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        type="button"
        aria-label="Close dashboard templates"
        disabled={applyingDashboardTemplate}
        onclick={() => dashboardTemplateDialog?.close()}
      >
        <X size={18} strokeWidth={1.8} aria-hidden="true" />
      </button>
    </div>

    <div class="dashboard-template-body">
      <div
        class="dashboard-template-grid"
        role="radiogroup"
        aria-label="Dashboard template"
      >
        {#each dashboardTemplates as template (template.id)}
          <button
            class={[
              "dashboard-template-option",
              selectedDashboardTemplateId === template.id && "is-selected",
            ]}
            type="button"
            role="radio"
            aria-checked={selectedDashboardTemplateId === template.id}
            onclick={() => (selectedDashboardTemplateId = template.id)}
            data-od-id={`dashboard-template-${template.id}`}
          >
            <span class="dashboard-template-preview" aria-hidden="true">
              {#each template.previewRows as row, rowIndex (`${template.id}-${rowIndex}`)}
                <span class="dashboard-template-preview-row">
                  {#each row as span, cellIndex (`${template.id}-${rowIndex}-${cellIndex}`)}
                    <i style:--dashboard-template-span={span}></i>
                  {/each}
                </span>
              {/each}
            </span>
            <span class="dashboard-template-copy">
              <span class="dashboard-template-title">
                <strong>{template.title}</strong>
                {#if selectedDashboardTemplateId === template.id}
                  <Check size={16} strokeWidth={1.9} aria-hidden="true" />
                {/if}
              </span>
              <span>{template.description}</span>
              <small>{template.widgetCount} template widgets</small>
            </span>
          </button>
        {/each}
      </div>

      {#if dashboardTemplateError}
        <p class="form-error dashboard-template-error" role="alert">
          {dashboardTemplateError}
        </p>
      {/if}
    </div>

    <div class="dashboard-template-actions">
      <p>
        Matching widgets keep their settings and media. Other widgets remain
        below the selected layout.
      </p>
      <div>
        <button
          class="ui-button ui-button--secondary"
          type="button"
          disabled={applyingDashboardTemplate}
          onclick={() => dashboardTemplateDialog?.close()}
        >
          Cancel
        </button>
        <button
          class="ui-button ui-button--primary"
          type="button"
          disabled={applyingDashboardTemplate || savingLayout}
          onclick={applySelectedDashboardTemplate}
          data-od-id="apply-dashboard-template"
        >
          {applyingDashboardTemplate
            ? "Applying…"
            : `Apply ${selectedDashboardTemplate.title}`}
        </button>
      </div>
    </div>
  </dialog>

  <dialog
    class="settings-dialog widget-library-dialog"
    {@attach captureWidgetLibraryDialog}
    onclose={() => (widgetInfoKind = "")}
    onclick={(event) =>
      event.target === widgetLibraryDialog && widgetLibraryDialog.close()}
    data-od-id="widget-library-dialog"
  >
    <div class="settings-heading">
      <div>
        <h2>Add a widget</h2>
        <p>New widgets are added to your dashboard.</p>
      </div>
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        aria-label="Close widget library"
        onclick={() => widgetLibraryDialog?.close()}
        ><X size={18} strokeWidth={1.8} aria-hidden="true" /></button
      >
    </div>
    <div class="widget-library-groups">
      {#each widgetCatalogGroups as group (group)}
        {@const groupItems = widgetCatalog.filter(
          (item) => item.group === group,
        )}
        <section
          class="widget-library-group"
          data-od-id={`widget-library-${group.toLowerCase()}`}
        >
          <h3>{group}</h3>
          <div class="widget-library-grid">
            {#each groupItems as item (item.kind)}
              {@const alreadyAdded =
                item.singleInstance &&
                widgets.some((widget) => widget.kind === item.kind)}
              {@const selectedMode = selectedWidgetMode(item)}
              <article
                class={[
                  "widget-library-item",
                  widgetInfoKind === item.kind && "is-expanded",
                ]}
                data-od-id={`widget-library-item-${item.kind}`}
              >
                <div class="widget-library-summary">
                  <button
                    class="widget-library-add"
                    type="button"
                    disabled={addingWidgetKind !== "" ||
                      savingLayout ||
                      alreadyAdded}
                    aria-label={alreadyAdded
                      ? `${item.title} is already on the dashboard`
                      : `Add ${item.title}`}
                    onclick={() => addWidget(item.kind, selectedMode)}
                    data-od-id={`add-widget-${item.kind}`}
                  >
                    <strong>{item.title}</strong>
                    {#if addingWidgetKind === item.kind || alreadyAdded}
                      <span class="data-note"
                        >{addingWidgetKind === item.kind
                          ? "Adding…"
                          : "Added"}</span
                      >
                    {/if}
                  </button>
                  <button
                    class="widget-library-info"
                    type="button"
                    aria-label={`${widgetInfoKind === item.kind ? "Hide" : "Show"} information about ${item.title}`}
                    aria-expanded={widgetInfoKind === item.kind}
                    aria-controls={`widget-info-${item.kind}`}
                    onclick={() => toggleWidgetInfo(item.kind)}
                    data-od-id={`widget-info-toggle-${item.kind}`}
                  >
                    <Info size={17} strokeWidth={1.8} aria-hidden="true" />
                  </button>
                </div>
                {#if widgetInfoKind === item.kind}
                  <div
                    class="widget-library-details"
                    id={`widget-info-${item.kind}`}
                  >
                    <p>{item.description}</p>
                    {#if item.modes.length > 1}
                      <div class="widget-mode-field">
                        <span>Display</span>
                        <div
                          class="widget-mode-options"
                          role="radiogroup"
                          aria-label={`${item.title} display mode`}
                        >
                          {#each item.modes as mode (mode.size)}
                            <button
                              type="button"
                              role="radio"
                              aria-checked={selectedMode === mode.size}
                              onclick={() =>
                                selectWidgetMode(item.kind, mode.size)}
                            >
                              {mode.label}
                            </button>
                          {/each}
                        </div>
                      </div>
                    {/if}
                    <small class="widget-library-instruction">
                      {item.modes.length > 1
                        ? `Select a display mode, then choose ${item.title} above to add it.`
                        : `Choose ${item.title} above to add it.`}
                    </small>
                  </div>
                {/if}
              </article>
            {/each}
          </div>
        </section>
      {/each}
    </div>
  </dialog>

  <DashboardWidgetSettingsDialog
    widget={widgetSettingsTarget}
    onUpdate={updateWidgetInstance}
    onClose={() => (widgetSettingsTarget = null)}
    onToast={showToast}
  />

  <dialog
    class="settings-dialog bookmark-dialog"
    {@attach captureBookmarkDialog}
    onclose={resetBookmarkManager}
    onclick={(event) =>
      event.target === bookmarkDialog && bookmarkDialog.close()}
    data-od-id="bookmark-manager-dialog"
  >
    <div class="settings-heading">
      <div>
        <h2>Bookmarks</h2>
        <p>Quick links for this account, with locally cached favicons.</p>
      </div>
      <button
        class="ui-button ui-button--ghost ui-button--icon dialog-close"
        type="button"
        aria-label="Close bookmark manager"
        onclick={() => bookmarkDialog?.close()}
      >
        <X size={18} strokeWidth={1.8} aria-hidden="true" />
      </button>
    </div>
    <div class="bookmark-dialog-body">
      <form
        class="bookmark-form"
        onsubmit={saveBookmark}
        data-od-id="bookmark-form"
      >
        <div class="bookmark-field">
          <label for="bookmark-title">Title</label>
          <input
            id="bookmark-title"
            class="bookmark-input"
            type="text"
            maxlength="120"
            autocomplete="off"
            required
            bind:value={bookmarkTitle}
            {@attach captureBookmarkTitleInput}
            data-od-id="bookmark-title"
          />
        </div>
        <div class="bookmark-field">
          <label for="bookmark-url">URL</label>
          <input
            id="bookmark-url"
            class="bookmark-input"
            type="url"
            maxlength="2048"
            inputmode="url"
            placeholder="https://example.com"
            autocomplete="url"
            required
            bind:value={bookmarkUrl}
            data-od-id="bookmark-url"
          />
        </div>
        <p class="bookmark-form-note">
          Favicons are fetched once through the server network policy. The link
          is still saved when a site has no compatible icon.
        </p>
        {#if bookmarkError}
          <p class="form-error bookmark-error" role="alert">
            {bookmarkError}
          </p>
        {/if}
        <button
          class="ui-button ui-button--primary bookmark-save"
          type="submit"
          disabled={savingBookmark || bookmarks.length >= 32}
          data-od-id="save-bookmark"
        >
          {savingBookmark
            ? "Saving…"
            : bookmarks.length >= 32
              ? "Bookmark limit reached"
              : "Save bookmark"}
        </button>
      </form>

      <section
        class="bookmark-manager"
        aria-labelledby="bookmark-manager-heading"
      >
        <div class="bookmark-manager-head">
          <h3 id="bookmark-manager-heading">Saved links</h3>
          <span>{bookmarks.length} / 32</span>
        </div>
        {#if bookmarks.length > 0}
          <div class="bookmark-manager-list">
            {#each bookmarks as bookmark (bookmark.id)}
              <article
                class="bookmark-manager-row"
                data-od-id={`managed-bookmark-${bookmark.id}`}
              >
                <span class="bookmark-favicon" aria-hidden="true">
                  <BookmarkIcon size={15} strokeWidth={1.8} />
                  {#if bookmark.has_favicon}
                    <img
                      src={bookmarkFaviconUrl(bookmark.id)}
                      alt=""
                      onerror={hideBrokenBookmarkFavicon}
                    />
                  {/if}
                </span>
                <!-- eslint-disable svelte/no-navigation-without-resolve -- user-saved external destination -->
                <a href={bookmark.url} target="_blank" rel="noreferrer">
                  <strong>{bookmark.title}</strong>
                  <small>{bookmarkHost(bookmark.url)}</small>
                </a>
                <!-- eslint-enable svelte/no-navigation-without-resolve -->
                <button
                  class={pendingBookmarkDeleteId === bookmark.id
                    ? "ui-button ui-button--danger bookmark-delete-confirm"
                    : "ui-button ui-button--ghost ui-button--icon"}
                  type="button"
                  disabled={deletingBookmarkId !== ""}
                  aria-label={pendingBookmarkDeleteId === bookmark.id
                    ? `Confirm removal of ${bookmark.title}`
                    : `Remove ${bookmark.title}`}
                  onclick={() => removeBookmark(bookmark)}
                  data-od-id={`delete-bookmark-${bookmark.id}`}
                >
                  {#if pendingBookmarkDeleteId === bookmark.id}
                    {deletingBookmarkId === bookmark.id
                      ? "Removing…"
                      : "Confirm"}
                  {:else}
                    <Trash2 size={16} strokeWidth={1.8} aria-hidden="true" />
                  {/if}
                </button>
              </article>
            {/each}
          </div>
        {:else}
          <p class="bookmark-manager-empty">
            Your first saved link will appear here and in the dashboard rail.
          </p>
        {/if}
      </section>
    </div>
  </dialog>
{/if}
