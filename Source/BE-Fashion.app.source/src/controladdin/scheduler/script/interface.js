/**
 * The global calendar variable
 */
let calendar = null;

/**
 * Icons that will be displayed in buttons of the headerToolbar/footerToolbar.
 * @param {object} icons Icons that will be displayed in buttons of the headerToolbar/footerToolbar.
 */
function ButtonIcons(icons) {
    calendar.setOption("buttonIcons", icons);
}

/**
 * Text that will be displayed on buttons of the headerToolbar/footerToolbar.
 * @param {object} text Text that will be displayed on buttons of the headerToolbar/footerToolbar.
 */
function ButtonText(text) {
    calendar.setOption("buttonText", text);
}

/**
 * Creates the Scheduler.
 */
function Create() {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add(
        "fontstack-normal",
        "small-font-size"
    );
    controlAddIn.innerHTML = "";

    let calendarEl = document.createElement("div");
    calendarEl.id = "calendar";
    controlAddIn.appendChild(calendarEl);

    calendar = new FullCalendar.Calendar(calendarEl, {
        aspectRatio: 1.9,
        dateClick: function(info) {
            console.log("dateClick", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnDateClick", [info]);
        },
        drop: function(info) {
            console.log("drop", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnDrop", [info]);
        },
        eventClick: function(info) {
            console.log("eventClick", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventClick", [info]);
        },
        eventDragStart: function(info) {
            console.log("eventDragStart", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventDragStart", [info]);
        },
        eventDragStop: function(info) {
            console.log("eventDragStop", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventDragStop", [info]);
        },
        eventDrop: function(info) {
            console.log("eventDrop", info);
            alert(info.event.title + " was dropped on " + info.event.start.toISOString());

            if (!confirm("Are you sure about this change?")) {
                info.revert();
            }
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventDrop", [info]);
        },
        eventLeave: function(info) {
            console.log("eventLeave", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventLeave", [info]);
        },
        eventReceive: function(info) {
            console.log("eventReceive", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventReceive", [info]);
        },
        eventResize: function(info) {
            console.log("eventResize", info);
            alert(info.event.title + " end is now " + info.event.end.toISOString());

            if (!confirm("is this okay?")) {
                info.revert();
            }
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventResize", [info]);
        },
        eventResizeStart: function(info) {
            console.log("eventResizeStart", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventResizeStart", [info]);
        },
        eventResizeEnd: function(info) {
            console.log("eventResizeEnd", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventResizeEnd", [info]);
        },
        headerToolbar: {
            start: 'prev,today,next',
            center: 'title',
            end: 'timeGridDay,timeGridWeek,dayGridMonth'
        },
        initialView: "dayGridMonth",
        locale: "de",
        navLinks: true,
        schedulerLicenseKey: 'CC-Attribution-NonCommercial-NoDerivatives', // switch for production
        windowResize: function(info) {
            console.log('The calendar has adjusted to a window resize. Current view: ' + info.view.type);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnWindowResize", [info]);
        }
    });
    calendar.render();
}

/**
 * Defines custom buttons that can be used in the headerToolbar/footerToolbar.
 * @param {object} buttons Custom buttons that can be used in the headerToolbar/footerToolbar.
 */
function CustomButtons(buttons) {
    calendar.setOption("customButtons", buttons);
}

/**
 * The separator text used for date-formatting ranges throughout the API.
 * This calendar-wide setting affects settings that render date ranges, like eventTimeFormat. The default will look something like 2:00pm - 3:00pm.
 * If you want to customize the title in the toolbar, use titleRangeSeparator instead.
 * @param {string} defaultRangeSeparator The separator text used for date-formatting ranges throughout the API.
 */
function DefaultRangeSeparator(defaultRangeSeparator) {
    calendar.setOption("defaultRangeSeparator", defaultRangeSeparator);
}

/**
 * Restores the container element to the state before FullCalendar was initialized.
 * Removes elements, events handlers, and internal data.
 */
function Destroy() {
    calendar.destroy();
}

/**
 * Defines the controls at the bottom of the calendar.
 * This settings accepts the same exact values as the HeaderToolbar option.
 * @param {object} footer The controls at the bottom of the calendar.
 */
function FooterToolbar(footer) {
    if (Object.keys(footer).length === 0 && footer.constructor === Object) {
        footer = false;
    }
    calendar.setOption("footerToolbar", footer);
}

/**
 * Defines the buttons and title at the top of the calendar.
 * @param {object} header Defines the buttons and title at the top of the calendar.
 */
function HeaderToolbar(header) {
    if (Object.keys(header).length === 0 && header.constructor === Object) {
        header = false;
    }
    calendar.setOption("headerToolbar", header);
}

/**
 * Will initially render a calendar, or if it is already rendered, will rerender it.
 */
function Render() {
    calendar.render();
}

/**
 * Determines the text that will be displayed in the headerToolbar's title.
 * @param {object} format The text that will be displayed in the headerToolbar's title.
 */
function TitleFormat(format) {
    calendar.setOption("titleFormat", format);
}

/**
 * Determines the separator text when formatting the date range in the toolbar title.
 * @param {string} separator The separator text when formatting the date range in the toolbar title.
 */
function TitleRangeSeparator(separator) {
    calendar.setOption("titleRangeSeparator", separator);
}