// Enable zen transparency
user_pref("zen.widget.linux.transparency", true);
user_pref("browser.tabs.allow_transparent_browser", true);
user_pref("zen.view.grey-out-inactive-windows", false);
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Fixes stale opaque regions (black boxes)
user_pref("widget.wayland.use-opaque-region", false);
user_pref("mozilla.widget.use-argb-visuals", true);
