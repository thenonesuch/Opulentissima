// ==UserScript==
// @name         Auto Skip YouTube Ads
// @version      3.0.0
// @description  Speed up and skip YouTube ads automatically
// @match        *://*.youtube.com/*
// @grant        none
// ==/UserScript==

(function () {
    'use strict';
    const SKIP = '.ytp-skip-ad-button,.ytp-ad-skip-button-modern,.ytp-ad-skip-button,button[id^="skip-button"],.ytp-ad-overlay-close-button';
    let wasAd = false, seeked = false, savedMuted = false;

    setInterval(() => {
        const player = document.querySelector('.html5-video-player');
        if (!player) return;
        const video = player.querySelector('video');
        const isAd = player.classList.contains('ad-showing');

        const btn = document.querySelector(SKIP);
        if (btn && btn.offsetParent !== null) btn.click();

        if (isAd && video) {
            if (!wasAd) { savedMuted = video.muted; seeked = false; }
            video.muted = true;
            video.playbackRate = 8;
            if (!seeked && isFinite(video.duration) && video.duration > 1) {
                seeked = true;
                video.currentTime = Math.max(0, video.duration - 0.1);
            }
        } else if (wasAd && video) {
            video.muted = savedMuted;
            video.playbackRate = 1;
        }
        wasAd = isAd;
    }, 500);
})();
