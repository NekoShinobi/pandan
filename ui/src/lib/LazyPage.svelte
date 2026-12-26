<script lang="ts" generics="Props extends Record<string, unknown>">
  import type { Component } from "svelte";

  let {
    page,
    props,
  }: {
    page: Promise<{ default: Component<Props> }>;
    props: NoInfer<Props>;
  } = $props();
</script>

{#await page}
  <p class="empty-state" role="status">Loading page…</p>
{:then { default: Page }}
  <Page {...props} />
{:catch}
  <div class="api-notice" role="alert">
    This page could not load.
    <button
      class="ui-button ui-button--secondary"
      type="button"
      onclick={() => window.location.reload()}
    >
      Reload Pandan
    </button>
  </div>
{/await}
