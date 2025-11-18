// Import and register all your controllers from the importmap under controllers/*

import { application } from "controllers/application"
console.log("Stimulus application loading controllers...");

// Eager load all controllers defined in the import map under controllers/**/*_controller
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)

// Lazy load controllers as they appear on the page (useful for Turbo Frames)
// import { lazyLoadControllersFrom } from "@hotwired/stimulus-loading"
// lazyLoadControllersFrom("controllers", application)
