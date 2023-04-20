# Pin npm packages by running ./bin/importmap

pin "application", preload: true
pin "@hotwired/turbo-rails", to: "turbo.min.js", preload: true
pin "@hotwired/stimulus", to: "stimulus.min.js", preload: true
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js", preload: true
pin_all_from "app/javascript/controllers", under: "controllers"
pin "plyr", to: "https://ga.jspm.io/npm:plyr@3.6.8/dist/plyr.min.js"
pin "stimulus", to: "https://ga.jspm.io/npm:stimulus@3.2.0/dist/stimulus.js"
