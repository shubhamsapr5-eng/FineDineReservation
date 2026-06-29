(function () {
    var storageKey = 'fineDineTheme';

    function getStoredTheme() {
        try {
            return localStorage.getItem(storageKey);
        } catch (error) {
            return null;
        }
    }

    function setStoredTheme(theme) {
        try {
            localStorage.setItem(storageKey, theme);
        } catch (error) {
            return;
        }
    }

    function applyTheme(theme) {
        document.documentElement.setAttribute('data-theme', theme);
        document.documentElement.style.colorScheme = theme;

        var buttons = document.querySelectorAll('[data-theme-toggle]');
        var labels = document.querySelectorAll('[data-theme-label]');
        var nextTheme = theme === 'dark' ? 'Light' : 'Dark';

        buttons.forEach(function (button) {
            button.setAttribute('aria-pressed', theme === 'dark' ? 'true' : 'false');
        });

        labels.forEach(function (label) {
            label.textContent = nextTheme;
        });
    }

    function resolveTheme() {
        var storedTheme = getStoredTheme();

        if (storedTheme === 'dark' || storedTheme === 'light') {
            return storedTheme;
        }

        var prefersDark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
        return prefersDark ? 'dark' : 'light';
    }

    function toggleTheme() {
        var currentTheme = document.documentElement.getAttribute('data-theme') || resolveTheme();
        var nextTheme = currentTheme === 'dark' ? 'light' : 'dark';

        applyTheme(nextTheme);
        setStoredTheme(nextTheme);
    }

    function init() {
        applyTheme(resolveTheme());

        document.querySelectorAll('[data-theme-toggle]').forEach(function (button) {
            button.addEventListener('click', toggleTheme);
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', init);
    } else {
        init();
    }
})();
