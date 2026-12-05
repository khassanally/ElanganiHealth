(function () {
  var current = document.body.getAttribute("data-page");
  if (current) {
    var active = document.querySelector('[data-nav="' + current + '"]');
    if (active) active.setAttribute("aria-current", "page");
  }

  var toggle = document.querySelector(".nav-toggle");
  if (toggle) {
    toggle.addEventListener("click", function () {
      var open = document.body.classList.toggle("nav-open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  document.querySelectorAll(".menu-btn").forEach(function (btn) {
    btn.addEventListener("click", function (event) {
      event.preventDefault();
      event.stopPropagation();
      var item = btn.closest(".has-menu");
      var open = item.classList.toggle("open");
      btn.setAttribute("aria-expanded", open ? "true" : "false");
    });
  });
  document.querySelectorAll(".has-menu").forEach(function (item) {
    item.addEventListener("mouseleave", function () {
      if (window.matchMedia("(min-width: 981px)").matches) {
        item.classList.remove("open");
        var btn = item.querySelector(".menu-btn");
        if (btn) btn.setAttribute("aria-expanded", "false");
      }
    });
  });

  var enquiry = document.querySelector("#enquiry");
  if (enquiry) {
    enquiry.addEventListener("submit", function (event) {
      event.preventDefault();
      if (!enquiry.checkValidity()) {
        enquiry.reportValidity();
        return;
      }
      enquiry.hidden = true;
      var done = document.querySelector("#enquiry-done");
      if (done) done.hidden = false;
    });
  }

  var fab = document.querySelector(".a11y-fab");
  if (fab) {
    var openBtn = fab.querySelector(".a11y-open");
    var panel = fab.querySelector(".a11y-panel");
    var sizes = ["100%", "112.5%", "125%"];
    var sizeIndex = 0;
    try {
      if (localStorage.getItem("hmht-contrast") === "1") document.body.classList.add("contrast");
      var saved = localStorage.getItem("hmht-size");
      if (saved) {
        sizeIndex = Math.max(0, sizes.indexOf(saved));
        document.documentElement.style.fontSize = sizes[sizeIndex];
      }
    } catch (err) {}
    openBtn.addEventListener("click", function () {
      var open = panel.hidden;
      panel.hidden = !open;
      openBtn.setAttribute("aria-expanded", open ? "true" : "false");
    });
    fab.addEventListener("click", function (event) {
      var action = event.target.getAttribute("data-a11y");
      if (!action) return;
      if (action === "up") sizeIndex = Math.min(sizes.length - 1, sizeIndex + 1);
      if (action === "down") sizeIndex = Math.max(0, sizeIndex - 1);
      if (action === "reset") sizeIndex = 0;
      if (action === "up" || action === "down" || action === "reset") {
        document.documentElement.style.fontSize = sizes[sizeIndex];
        try { localStorage.setItem("hmht-size", sizes[sizeIndex]); } catch (err) {}
      }
      if (action === "contrast") {
        document.body.classList.toggle("contrast");
        try { localStorage.setItem("hmht-contrast", document.body.classList.contains("contrast") ? "1" : "0"); } catch (err) {}
      }
    });
  }

  var gate = document.querySelector("#gate-form");
  if (gate && !document.documentElement.classList.contains("unlocked")) {
    var field = document.querySelector("#gate-password");
    var error = document.querySelector("#gate-error");
    if (field) field.focus();
    gate.addEventListener("submit", function (event) {
      event.preventDefault();
      if (field && field.value === "Elangani") {
        try { localStorage.setItem("hmht-gate", "1"); } catch (err) {}
        document.documentElement.classList.add("unlocked");
      } else if (error) {
        error.hidden = false;
        if (field) field.select();
      }
    });
  }
})();
