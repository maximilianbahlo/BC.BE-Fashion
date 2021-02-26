/**
 * Adds a new event to the calendar.
 * 
 * https://fullcalendar.io/docs/Calendar-addEvent
 * @param {Object} eventObject The event to add to the calendar.
 */
function AddEvent(eventObject) {
    calendar.addEvent(eventObject);
}

/**
 * Adds new events to the calendar.
 * 
 * https://fullcalendar.io/docs/Calendar-addEvent
 * @param {array} eventArray The events to add to the calendar.
 */
function AddEvents(eventArray) {
    for (let i = 0; i < eventArray.length; i++) {
        calendar.addEvent(eventArray[i]);
    }
}

/**
 * Adds a new eventSource to the calendar.
 * 
 * https://fullcalendar.io/docs/event-source-object
 * @param {object} eventSource The eventSource to add to the calendar.
 */
function AddEventSource(eventSource) {
    calendar.addEventSource(eventSource);
}

/**
 * Adds new eventSources to the calendar.
 * 
 * https://fullcalendar.io/docs/event-source-object
 * @param {array} eventSources The eventSources to add to the calendar.
 */
function AddEventSources(eventSources) {
    for (let i = 0; i < eventSources.length; i++) {
        calendar.addEventSource(eventSources[i]);
    }
}

/**
 * Allows programmatic rendering of a new resource on the calendar after the initial set of resources has already been displayed.
 * 
 * https://fullcalendar.io/docs/addResource
 * @param {object} resourceObject The resource to add to the calendar.
 */
function AddResource(resourceObject) {
    calendar.AddResource(resourceObject);
}

/**
 * Allows programmatic rendering of a new resource on the calendar after the initial set of resources has already been displayed.
 * 
 * https://fullcalendar.io/docs/addResource
 * @param {array} resourceArray The resources to add to the calendar.
 */
function AddResources(resourceArray) {
    for (let i = 0; i < resourceArray.length; i++) {
        calendar.addResource(resourceArray[i]);
    }
}

/**
 * Determines how an event’s duration should be mutated when it is dragged from a timed section to an all-day section and vice versa.
 * 
 * https://fullcalendar.io/docs/allDayMaintainDuration
 * @param {boolean} value 
 */
function AllDayMaintainDuration(value) {
    calendar.setOption("allDayMaintainDuration", value);
}

/**
 * Sets the width-to-height aspect ratio of the calendar.
 * 
 * https://fullcalendar.io/docs/aspectRatio
 * @param {string} ratio The width-to-height aspect ratio of the calendar.
 */
function AspectRatio(ratio) {
    calendar.setOption("aspectRatio", ratio);
}

/**
 * Emphasizes certain time slots on the calendar. By default, Monday-Friday, 9am-5pm.
 * 
 * https://fullcalendar.io/docs/businessHours
 * @param {boolean | object | number[]} value The time slots to emphasize on the calendar.
 */
function BusinessHours(value) {
    calendar.setOption("businessHours", value);
}

/**
 * Icons that will be displayed in buttons of the headerToolbar/footerToolbar.
 * 
 * https://fullcalendar.io/docs/buttonIcons
 * @param {object} icons Icons that will be displayed in buttons of the headerToolbar/footerToolbar.
 */
function ButtonIcons(icons) {
    calendar.setOption("buttonIcons", icons);
}

/**
 * Text that will be displayed on buttons of the headerToolbar/footerToolbar.
 * 
 * https://fullcalendar.io/docs/buttonText
 * @param {object} text Text that will be displayed on buttons of the headerToolbar/footerToolbar.
 */
function ButtonText(text) {
    calendar.setOption("buttonText", text);
}

/**
 * Sets the height of the view area of the calendar.
 * 
 * https://fullcalendar.io/docs/contentHeight
 * @param {string} height The height of the view area of the calendar.
 */
function ContentHeight(height) {
    calendar.setOption("contentHeight", height);
}

/**
 * Creates the Scheduler.
 */
function Create() {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add(
        "fontstack-normal",
        "small-font-size",
    );
    controlAddIn.innerHTML = "";

    let calendarEl = document.createElement("div");
    calendarEl.id = "calendar";
    calendarEl.setAttribute("style", "height:100%;");
    controlAddIn.appendChild(calendarEl);

    calendar = new FullCalendar.Calendar(calendarEl, {
        contentHeight: 530,
        dateClick: function(info) {
            console.log("dateClick", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnDateClick", [info]);
        },
        drop: function(info) {
            console.log("drop", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnDrop", [info]);
        },
        eventAdd: function(info) {
            console.log("eventAdd", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventAdd", [info]);
        },
        eventChange: function(info) {
            console.log("eventChange", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventChange", [info]);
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
        eventMouseEnter: function(info) {
            console.log("eventMouseEnter", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventMouseEnter", [info]);
        },
        eventMouseLeave: function(info) {
            console.log("eventMouseLeave", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventMouseLeave", [info]);
        },
        eventReceive: function(info) {
            console.log("eventReceive", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventReceive", [info]);
        },
        eventRemove: function(info) {
            console.log("eventRemove", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventRemove", [info]);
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
        eventsSet: function(info) {
            console.log("eventsSet", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnEventsSet", [info]);
        },
        headerToolbar: {
            start: 'prev,today,next',
            center: 'title',
            end: 'timeGridDay,timeGridWeek,dayGridMonth'
        },
        initialView: "dayGridMonth",
        locale: "de",
        navLinks: true,
        resourceAdd: function(info) {
            console.log("resourceAdd", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnResourceAdd", [info]);
        },
        resourceChange: function(info) {
            console.log("resourceChange", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnResourceChange", [info]);
        },
        resourceRemove: function(info) {
            console.log("resourceRemove", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnResourceRemove", [info]);
        },
        resourcesSet: function(info) {
            console.log("resourcesSet", info);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnResourcesSet", [info]);
        },
        schedulerLicenseKey: '0004669178-fcs-1611742981',
        windowResize: function(info) {
            console.log('The calendar has adjusted to a window resize. Current view: ' + info.view.type);
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnWindowResize", [info]);
        }
    });
    calendar.render();
}

/**
 * Defines custom buttons that can be used in the headerToolbar/footerToolbar.
 * 
 * https://fullcalendar.io/docs/customButtons
 * @param {object} buttons Custom buttons that can be used in the headerToolbar/footerToolbar.
 */
function CustomButtons(buttons) {
    calendar.setOption("customButtons", buttons);
}

/**
 * Determines the text that will be displayed on the calendar’s column headings.
 * 
 * https://fullcalendar.io/docs/dayHeaderFormat
 * @param {object} format The text that will be displayed on the calendar’s column headings.
 */
function DayHeaderFormat(format) {
    calendar.setOption("dayHeaderFormat", format);
}

/**
 * Whether the day headers should appear. For the Month, TimeGrid, and DayGrid views.
 * 
 * https://fullcalendar.io/docs/dayHeaders
 * @param {boolean} show 
 */
function DayHeaders(show) {
    calendar.setOption("dayHeaders", show);
}

/**
 * The max number of stacked event levels within a given day. This includes the +more link if present. The rest will show up in a popover.
 * 
 * https://fullcalendar.io/docs/dayMaxEventRows
 * @param {boolean | number} value 
 */
function DayMaxEventRows(value) {
    calendar.setOption("dayMaxEventRows", value);
}

/**
 * The max number of events within a given day, not counting the +more link. The rest will show up in a popover.
 * 
 * https://fullcalendar.io/docs/dayMaxEvents
 * @param {boolean | number} value 
 */
function DayMaxEvents(value) {
    calendar.setOption("dayMaxEvents", value);
}

/**
 * If specified, when the calendar gets narrow enough where day cells can no longer meet their dayMinWidth, horizontal scrollbars will appear.
 * 
 * https://fullcalendar.io/docs/dayMinWidth
 * @param {number} minWidth 
 */
function DayMinWidth(minWidth) {
    calendar.setOption("dayMinWidth", minWidth);
}

/**
 * Determines the date format of title of the popover created by the moreLinkClick option.
 * 
 * https://fullcalendar.io/docs/dayPopoverFormat
 * @param {object} format The date format of title of the popover created by the moreLinkClick option.
 */
function DayPopoverFormat(format) {
    calendar.setOption("dayPopoverFormat", format);
}

/**
 * Determines the default value for each Event Object’s allDay property when it is unspecified.
 * 
 * https://fullcalendar.io/docs/defaultAllDay
 * @param {boolean} value 
 */
function DefaultAllDay(value) {
    calendar.setOption("defaultAllDay", value);
}

/**
 * A fallback duration for all-day Event Objects without a specified end value.
 * 
 * https://fullcalendar.io/docs/defaultAllDayEventDuration
 * @param {object} duration 
 */
function DefaultAllDayEventDuration(duration) {
    calendar.setOption("defaultAllDayEventDuration", duration);
}

/**
 * The separator text used for date-formatting ranges throughout the API.
 * 
 * https://fullcalendar.io/docs/defaultRangeSeparator
 * @param {string} defaultRangeSeparator The separator text used for date-formatting ranges throughout the API.
 */
function DefaultRangeSeparator(defaultRangeSeparator) {
    calendar.setOption("defaultRangeSeparator", defaultRangeSeparator);
}

/**
 * A fallback duration for timed Event Objects without a specified end value.
 * 
 * https://fullcalendar.io/docs/defaultTimedEventDuration
 * @param {string} duration 
 */
function DefaultTimedEventDuration(duration) {
    calendar.setOption("defaultTimedEventDuration", duration);
}

/**
 * Restores the container element to the state before FullCalendar was initialized.
 * Removes elements, events handlers, and internal data.
 * 
 * https://fullcalendar.io/docs/destroy
 */
function Destroy() {
    calendar.destroy();
}

/**
 * The direction that elements in the calendar are rendered. Either left-to-right or right-to-left.
 * 
 * https://fullcalendar.io/docs/direction
 * @param {string} direction The direction that elements in the calendar are rendered.
 */
function Direction(direction) {
    calendar.setOption("direction", direction);
}

/**
 * Whether or not to display an event’s end time.
 * 
 * https://fullcalendar.io/docs/displayEventEnd
 * @param {boolean} value 
 */
function DisplayEventEnd(value) {
    calendar.setOption("displayEventEnd", value);
}

/**
 * Whether or not to display the text for an event’s date/time.
 * 
 * https://fullcalendar.io/docs/displayEventTime
 * @param {boolean} value 
 */
function DisplayEventTime(value) {
    calendar.setOption("displayEventTime", value);
}

/**
 * Time it takes for an event to revert to its original position after an unsuccessful drag.
 * 
 * https://fullcalendar.io/docs/dragRevertDuration
 * @param {number} duration Time to revert in ms.
 */
function DragRevertDuration(duration) {
    calendar.setOption("dragRevertDuration", duration);
}

/**
 * Whether to automatically scroll the scroll-containers during event drag-and-drop and date selecting.
 * 
 * https://fullcalendar.io/docs/dragScroll
 * @param {boolean} value 
 */
function DragScroll(value) {
    calendar.setOption("dragScroll", value);
}

/**
 * Determines if external draggable elements or events from other calendars can be dropped onto the calendar.
 * 
 * https://fullcalendar.io/docs/droppable
 * @param {boolean} value 
 */
function Droppable(value) {
    calendar.setOption("droppable", value);
}

/**
 * Determines whether the events on the calendar can be modified.
 * 
 * https://fullcalendar.io/docs/editable
 * @param {boolean} value 
 */
function Editable(value) {
    calendar.setOption("editable", value);
}

/**
 * Sets the background color for all events on the calendar.
 * You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
 * 
 * https://fullcalendar.io/docs/eventBackgroundColor
 * @param {string} color The background color for all events on the calendar.
 */
function EventBackgroundColor(color) {
    calendar.setOption("eventBackgroundColor", color);
}

/**
 * Sets the border color for all events on the calendar.
 * You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
 * 
 * https://fullcalendar.io/docs/eventBorderColor
 * @param {string} color The border color for all events on the calendar.
 */
function EventBorderColor(color) {
    calendar.setOption("eventBorderColor", color);
}

/**
 * Sets the background and border colors for all events on the calendar.
 * You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
 * 
 * https://fullcalendar.io/docs/eventColor
 * @param {string} color The background and border colors for all events on the calendar.
 */
function EventColor(color) {
    calendar.setOption("eventColor", color);
}

/**
 * Controls which preset rendering style events use.
 * 
 * https://fullcalendar.io/docs/eventDisplay
 * @param {string} display The preset rendering style events use.
 */
function EventDisplay(display) {
    calendar.setOption("eventDisplay", display);
}

/**
 * How many pixels the user’s mouse/touch must move before an event drag activates.
 * 
 * https://fullcalendar.io/docs/eventDragMinDistance
 * @param {number} distance The distance in pixel. 
 */
function EventDragMinDistance(distance) {
    calendar.setOption("eventDragMinDistance", distance);
}

/**
 * Allow events’ durations to be editable through resizing.
 * 
 * https://fullcalendar.io/docs/eventDurationEditable
 * @param {boolean} value 
 */
function EventDurationEditable(value) {
    calendar.setOption("eventDurationEditable", value);
}

/**
 * For touch devices, the amount of time the user must hold down before an event becomes draggable.
 *
 * https://fullcalendar.io/docs/eventLongPressDelay
 * @param {number} delay The amount of time (in ms) the user must hold down before an event becomes draggable.
 */
function EventLongPressDelay(delay) {
    calendar.setOption("eventLongPressDelay", delay);
}

/**
 * Whether the user can resize an event from its starting edge.
 * 
 * https://fullcalendar.io/docs/eventResizableFromStart
 * @param {boolean} value 
 */
function EventResizableFromStart(value) {
    calendar.setOption("eventResizableFromStart", value);
}

/**
 * Determines whether the user can drag events between resources.
 * 
 * https://fullcalendar.io/docs/eventResourceEditable
 * @param {boolean} value 
 */
function EventResourceEditable(value) {
    calendar.setOption("eventResourceEditable", value);
}

/**
 * Allow events’ start times to be editable through dragging.
 * 
 * https://fullcalendar.io/docs/eventStartEditable
 * @param {boolean} value 
 */
function EventStartEditable(value) {
    calendar.setOption("eventStartEditable", value);
}

/**
 * Sets the text color for all events on the calendar.
 * You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
 * 
 * https://fullcalendar.io/docs/eventTextColor
 * @param {string} color The text color for all events on the calendar.
 */
function EventTextColor(color) {
    calendar.setOption("eventTextColor", color);
}

/**
 * If the rows of a given view don't take up the entire height, they will expand to fit.
 * 
 * https://fullcalendar.io/docs/expandRows
 * @param {boolean} expand
 */
function ExpandRows(expand) {
    calendar.setOption("expandRows", expand);
}

/**
 * When this setting is activated, only resources that have associated events will be displayed.
 * 
 * https://fullcalendar.io/docs/filterResourcesWithEvents
 * @param {boolean} filter 
 */
function FilterResourcesWithEvents(filter) {
    calendar.setOption("filterResourcesWithEvents", filter);
}

/**
 * The day that each week begins.
 * 
 * https://fullcalendar.io/docs/firstDay
 * @param {number} day The day that each week begins (Sunday = 0).
 */
function FirstDay(day) {
    calendar.setOption("firstDay", day);
}

/**
 * A flag to force assignment of an event’s end if it is unspecified.
 * 
 * https://fullcalendar.io/docs/forceEventDuration
 * @param {boolean} value 
 */
function ForceEventDuration(value) {
    calendar.setOption("forceEventDuration", value);
}

/**
 * Defines the controls at the bottom of the calendar.
 * 
 * https://fullcalendar.io/docs/footerToolbar
 * @param {object} footer The controls at the bottom of the calendar.
 */
function FooterToolbar(footer) {
    if (Object.keys(footer).length === 0 && footer.constructor === Object) {
        footer = false;
    }
    calendar.setOption("footerToolbar", footer);
}

/**
 * Moves the calendar to an arbitrary date.
 * 
 * https://fullcalendar.io/docs/Calendar-gotoDate
 * @param {date} date The date to go to.
 */
function GotoDate(date) {
    calendar.gotoDate(date);
}

/**
 * Whether to automatically resize the calendar when the browser window resizes.
 * 
 * https://fullcalendar.io/docs/handleWindowResize
 * @param {boolean} windowResize
 */
function HandleWindowResize(windowResize) {
    calendar.setOption("handleWindowResize", windowResize);
}

/**
 * Defines the buttons and title at the top of the calendar.
 * 
 * https://fullcalendar.io/docs/headerToolbar
 * @param {object} header Defines the buttons and title at the top of the calendar.
 */
function HeaderToolbar(header) {
    if (Object.keys(header).length === 0 && header.constructor === Object) {
        header = false;
    }
    calendar.setOption("headerToolbar", header);
}

/**
 * Sets the height of the entire calendar, including header and footer.
 * 
 * https://fullcalendar.io/docs/height
 * @param {string} height The height of the entire calendar, including header and footer.
 */
function Height(height) {
    calendar.setOption("height", height);
}

/**
 * Exclude certain days-of-the-week from being displayed.
 * 
 * https://fullcalendar.io/docs/hiddenDays
 * @param {array} days An array of day-of-week indices to hide. Each index is zero-base (Sunday=0) and ranges from 0-6.
 */
function HiddenDays(days) {
    calendar.setOption("hiddenDays", days);
}

/**
 * Moves the calendar forward/backward an arbitrary amount of time.
 * 
 * https://fullcalendar.io/docs/Calendar-incrementDate
 * @param {object} increment The date increment to move to.
 */
function IncrementDate(increment) {
    calendar.incrementDate(increment);
}

/**
 * Sets the localization of the calendar.
 * 
 * https://fullcalendar.io/docs/locale
 * @param {string} locale The localization code to set.
 */
function Locale(locale) {
    calendar.setOption("locale", locale);
}

/**
 * For touch devices, the amount of time the user must hold down before an event becomes draggable or a date becomes selectable.
 * 
 * https://fullcalendar.io/docs/longPressDelay
 * @param {number} delay The amount of time (in ms) the user must hold down before an event becomes draggable or a date becomes selectable.
 */
function LongPressDelay(delay) {
    calendar.setOption("longPressDelay", delay);
}

/**
 * Determines what happens upon a day heading nav-link click.
 * 
 * https://fullcalendar.io/docs/navLinkDayClick
 * @param {string} value 
 */
function NavLinkDayClick(value) {
    if (value.indexOf("function") !== -1) {
        calendar.setOption("navLinkDayClick", new Function("return " + value)());
    } else {
        calendar.setOption("navLinkDayClick", value);
    }
}

/**
 * Determines if day names and week names are clickable.
 * 
 * https://fullcalendar.io/docs/navLinks
 * @param {boolean} value 
 */
function NavLinks(value) {
    calendar.setOption("navLinks", value);
}

/**
 * Determines what happens upon a week-number nav-link click.
 * 
 * https://fullcalendar.io/docs/navLinkWeekClick
 * @param {string} value 
 */
function NavLinkWeekClick(value) {
    if (value.indexOf("function") !== -1) {
        calendar.setOption("navLinkWeekClick", new Function("return " + value)());
    } else {
        calendar.setOption("navLinkWeekClick", value);
    }
}

/**
 * Moves the calendar one step forward (by a month or week for example).
 * 
 * https://fullcalendar.io/docs/Calendar-next
 */
function Next() {
    calendar.next();
}

/**
 * When an event’s end time spans into another day, the minimum time it must be in order for it to render as if it were on that day.
 * 
 * https://fullcalendar.io/docs/nextDayThreshold
 * @param {Duration} threshold 
 */
function NextDayThreshold(threshold) {
    calendar.setOption("nextDayThreshold", threshold);
}

/**
 * Moves the calendar forward one year.
 * 
 * https://fullcalendar.io/docs/Calendar-nextYear
 */
function NextYear() {
    calendar.nextYear();
}

/**
 * Explicitly sets the “today” date of the calendar. This is the day that is normally highlighted in yellow.
 * 
 * https://fullcalendar.io/docs/now
 * @param {Date | string} date 
 */
function Now(date) {
    if (date.indexOf("function") !== -1) {
        calendar.setOption("now", new Function("return " + date)());
    } else {
        calendar.setOption("now", date);
    }
}

/**
 * Whether or not to display a marker indicating the current time.
 * 
 * https://fullcalendar.io/docs/nowIndicator
 * @param {boolean} value 
 */
function NowIndicator(value) {
    calendar.setOption("nowIndicator", value);
}

/**
 * Moves the calendar one step back (by a month or week for example).
 * 
 * https://fullcalendar.io/docs/Calendar-prev
 */
function Prev() {
    calendar.prev();
}

/**
 * Moves the calendar back one year.
 * 
 * https://fullcalendar.io/docs/Calendar-prevYear
 */
function PrevYear() {
    calendar.prevYear();
}

/**
 * When to render multiple asynchronous event sources in an individual or batched manner.
 * 
 * https://fullcalendar.io/docs/progressiveEventRendering
 * @param {boolean} value 
 */
function ProgressiveEventRendering(value) {
    calendar.setOption("progressiveEventRendering", value);
}

/**
 * Causes the resource data to be fetched and freshly rerendered.
 * 
 * https://fullcalendar.io/docs/refetchResources
 */
function RefetchResources() {
    calendar.refetchResources();
}

/**
 * Will initially render a calendar, or if it is already rendered, will rerender it.
 * 
 * https://fullcalendar.io/docs/render
 */
function Render() {
    calendar.render();
}

/**
 * Determines the ordering of the resource list.
 * 
 * https://fullcalendar.io/docs/resourceOrder
 * @param {string} order The ordering of the resource list.
 */
function ResourceOrder(order) {
    cale.setOption("resourceOrder", order);
}

/**
 * Determines how far forward the scroll pane is initially scrolled.
 * 
 * https://fullcalendar.io/docs/scrollTime
 * @param {string} time 
 */
function ScrollTime(time) {
    calendar.setOption("scrollTime", time);
}

/**
 * Programatically scroll the current view to the given time.
 * 
 * https://fullcalendar.io/docs/scrollToTime
 * @param {object} time The time to scroll to.
 */
function ScrollToTime(time) {
    calendar.scrollToTime(time);
}

/**
 * A method for programmatically selecting a period of time.
 * 
 * https://fullcalendar.io/docs/Calendar-select
 * @param {Date} date 
 * @param {Date} date 
 */
function Select(date, date) {
    calendar.select(date, date);
}

/**
 * Allows a user to highlight multiple days or timeslots by clicking and dragging.
 * 
 * https://fullcalendar.io/docs/selectable
 * @param {boolean} value 
 */
function Selectable(value) {
    calendar.setOption("selectable", value);
}

/**
 * Exact programmatic control over where the user can select.
 * 
 * https://fullcalendar.io/docs/selectAllow
 * @param {string} value 
 */
function SelectAllow(value) {
    if (value.indexOf("function") !== -1) {
        calendar.setOption("selectAllow", new Function("return " + value)());
    } else {
        calendar.setOption("selectAllow", value);
    }
}

/**
 * Limits user selection to certain windows of time.
 * 
 * https://fullcalendar.io/docs/selectConstraint
 * @param {string | object} value 
 */
function SelectConstraint(value) {
    calendar.setOption("selectConstraint", value);
}

/**
 * For touch devices, the amount of time the user must hold down before a date becomes selectable.
 * 
 * https://fullcalendar.io/docs/selectLongPressDelay
 * @param {number} delay The amount of time (in ms) the user must hold down before a date becomes selectable.
 */
function SelectLongPressDelay(delay) {
    calendar.setOption("selectLongPressDelay", delay);
}

/**
 * The minimum distance the user’s mouse must travel after a mousedown, before a selection is allowed.
 * 
 * https://fullcalendar.io/docs/selectMinDistance
 * @param {number} distance 
 */
function SelectMinDistance(distance) {
    calendar.setOption("selectMinDistance", distance);
}

/**
 * Whether to draw a “placeholder” event while the user is dragging.
 * 
 * https://fullcalendar.io/docs/selectMirror
 * @param {boolean} value 
 */
function SelectMirror(value) {
    calendar.setOption("selectMirror", value);
}

/**
 * Determines whether the user is allowed to select periods of time that are occupied by events.
 * 
 * https://fullcalendar.io/docs/selectOverlap
 * @param {boolean | string} value 
 */
function SelectOverlap(value) {
    if (value.indexOf("function") !== -1) {
        calendar.setOption("selectOverlap", new Function("return " + value)());
    } else {
        calendar.setOption("selectOverlap", value);
    }
}

/**
 * The frequency for displaying time slots.
 * 
 * https://fullcalendar.io/docs/slotDuration
 * @param {string} duration 
 */
function SlotDuration(duration) {
    calendar.setOption("slotDuration", duration);
}

/**
 * Determines the text that will be displayed within a time slot.
 * 
 * https://fullcalendar.io/docs/slotLabelFormat
 * @param {object | array} format The text that will be displayed within a time slot.
 */
function SlotLabelFormat(format) {
    calendar.setOption("slotLabelFormat", format);
}

/**
 * The frequency that the time slots should be labelled with text.
 * 
 * https://fullcalendar.io/docs/slotLabelInterval
 * @param {string} interval 
 */
function SlotLabelInterval(interval) {
    calendar.setOption("slotLabelInterval", interval);
}

/**
 * Determines the last time slot that will be displayed for each day.
 * In line with the discussion about the Event object, it is important to stress that this should be specified as an exclusive end time.
 * 
 * https://fullcalendar.io/docs/slotMaxTime
 * @param {string} maxTime The last time slot that will be displayed for each day. 
 */
function SlotMaxTime(maxTime) {
    calendar.setOption("slotMaxTime", maxTime);
}

/**
 * Determines the first time slot that will be displayed for each day.
 * 
 * https://fullcalendar.io/docs/slotMinTime
 * @param {string} minTime The first time slot that will be displayed for each day.
 */
function SlotMinTime(minTime) {
    calendar.setOption("slotMinTime", minTime);
}

/**
 * The time interval at which a dragged event will snap to the time axis. Also affects the granularity at which selections can be made.
 * 
 * https://fullcalendar.io/docs/snapDuration
 * @param {string} duration The time interval at which a dragged event will snap to the time axis.
 */
function SnapDuration(duration) {
    calendar.setOption("snapDuration", duration);
}

/**
 * Whether to fix the view’s horizontal scrollbar to the bottom of the viewport while scrolling.
 * 
 * https://fullcalendar.io/docs/stickyFooterScrollbar
 * @param {string | boolean} sticky 
 */
function StickyFooterScrollbar(sticky) {
    calendar.setOption("stickyFooterScrollbar", sticky);
}

/**
 * Whether to fix the date-headers at the top of the calendar to the viewport while scrolling.
 * 
 * https://fullcalendar.io/docs/stickyHeaderDates
 * @param {string | boolean} sticky 
 */
function StickyHeaderDates(sticky) {
    calendar.setOption("stickyHeaderDates", sticky);
}

/**
 * Determines the text that will be displayed in the headerToolbar's title.
 * 
 * https://fullcalendar.io/docs/titleFormat
 * @param {object} format The text that will be displayed in the headerToolbar's title.
 */
function TitleFormat(format) {
    calendar.setOption("titleFormat", format);
}

/**
 * Determines the separator text when formatting the date range in the toolbar title.
 * 
 * https://fullcalendar.io/docs/titleRangeSeparator
 * @param {string} separator The separator text when formatting the date range in the toolbar title.
 */
function TitleRangeSeparator(separator) {
    calendar.setOption("titleRangeSeparator", separator);
}

/**
 * Moves the calendar to the current date.
 * 
 * https://fullcalendar.io/docs/Calendar-today
 */
function Today() {
    calendar.today();
}

/**
 * A method for programmatically clearing the current selection.
 * 
 * https://fullcalendar.io/docs/Calendar-unselect
 */
function Unselect() {
    calendar.unselect();
}

/**
 * Whether clicking elsewhere on the page will cause the current selection to be cleared.
 * 
 * https://fullcalendar.io/docs/unselectAuto
 * @param {boolean} value 
 */
function UnselectAuto(value) {
    calendar.setOption("unselectAuto", value);
}

/**
 * A way to specify elements that will ignore the unselectAuto option.
 * 
 * https://fullcalendar.io/docs/unselectCancel
 * @param {string} value 
 */
function UnselectCancel(value) {
    calendar.setOption("unselectCancel", value);
}

/**
 * Immediately forces the calendar to readjusts its size.
 * 
 * https://fullcalendar.io/docs/updateSize
 */
function UpdateSize() {
    calendar.updateSize();
}

/**
 * Whether to include Saturday/Sunday columns in any of the calendar views.
 * 
 * https://fullcalendar.io/docs/weekends
 * @param {boolean} value 
 */
function Weekends(value) {
    calendar.setOption("weekends", value);
}

/**
 * The method for calculating week numbers that are displayed with the weekNumbers setting.
 * 
 * https://fullcalendar.io/docs/weekNumberCalculation
 * @param {string} value 
 */
function WeekNumberCalculation(value) {
    if (value.indexOf("function") !== -1) {
        calendar.setOption("weekNumberCalculation", new Function("return " + value)());
    } else {
        calendar.setOption("weekNumberCalculation", value);
    }
}

/**
 * Controls the week number text.
 * 
 * https://fullcalendar.io/docs/weekNumberFormat
 * @param {object} format 
 */
function WeekNumberFormat(format) {
    calendar.setOption("weekNumberFormat", format);
}

/**
 * Determines if week numbers should be displayed on the calendar.
 * 
 * https://fullcalendar.io/docs/weekNumbers
 * @param {boolean} value 
 */
function WeekNumbers(value) {
    calendar.setOption("weekNumbers", value);
}

/**
 * The heading text for week numbers. Also affects weeks in date formatting.
 * 
 * https://fullcalendar.io/docs/weekText
 * @param {string} text The heading text for week numbers.
 */
function WeekText(text) {
    calendar.setOption("weekText", text);
}

/**
 * The time the calendar will wait to adjust its size after a window resize occurs, in milliseconds.
 * 
 * https://fullcalendar.io/docs/windowResizeDelay
 * @param {number} delay 
 */
function WindowResizeDelay(delay) {
    calendar.setOption("windowResizeDelay", delay);
}