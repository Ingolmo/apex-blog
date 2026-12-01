/* Install as an application static JS file. Captures errors from initial and AJAX images. */
(function () {
    "use strict";
    if (window.gameCoverFallbackInstalled) { return; }
    window.gameCoverFallbackInstalled = true;
    document.addEventListener("error", function (event) {
        var img = event.target;
        var region = document.getElementById("game_cover_catalog") ||
            document.getElementById("game_details");
        if (!(img instanceof HTMLImageElement) || !region || !region.contains(img) ||
                img.dataset.coverFallbackApplied === "true") { return; }
        var fallback = region.dataset.coverFallback;
        if (!fallback) { return; }
        var url = new URL(fallback, document.baseURI);
        if (url.origin !== window.location.origin) { return; }
        img.dataset.coverFallbackApplied = "true";
        img.removeAttribute("srcset");
        img.src = url.href;
    }, true);
}());
