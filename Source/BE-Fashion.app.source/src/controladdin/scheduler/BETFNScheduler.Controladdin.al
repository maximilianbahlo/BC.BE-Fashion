/// <summary>
/// Creates a calendar / planning table.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN Scheduler"
{
    RequestedHeight = 480;
    MinimumHeight = 480;
    MaximumHeight = 1000;
    RequestedWidth = 700;
    MinimumWidth = 700;
    MaximumWidth = 1400;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/scheduler/script/fullcalendar.main.min.js',
            'src/controladdin/scheduler/script/fullcalendar.locales-all.min.js',
            'src/controladdin/scheduler/script/main.js',
            'src/controladdin/scheduler/script/interface.js';
    StyleSheets = 'src/controladdin/scheduler/stylesheet/fullcalendar.main.min.css',
            'src/controladdin/global.css',
            'src/controladdin/scheduler/stylesheet/main.css';
    StartupScript = 'src/controladdin/scheduler/script/startup.js';

    event OnReady()

    event OnDateClick(DateObject: JsonObject)

    event OnDrop(Droppable: JsonObject)

    event OnEventAdd(EventObject: JsonObject)

    event OnEventChange(EventObject: JsonObject)

    event OnEventClick(EventObject: JsonObject)

    event OnEventDragStart(EventObject: JsonObject)

    event OnEventDragStop(EventObject: JsonObject)

    event OnEventDrop(EventObject: JsonObject)

    event OnEventLeave(EventObject: JsonObject)

    event OnEventMouseEnter(EventObject: JsonObject)

    event OnEventMouseLeave(EventObject: JsonObject)

    event OnEventReceive(EventObject: JsonObject)

    event OnEventRemove(EventObject: JsonObject)

    event OnEventResize(EventObject: JsonObject)

    event OnEventResizeStart(EventObject: JsonObject)

    event OnEventResizeEnd(EventObject: JsonObject)

    event OnEventsSet(Events: JsonArray)

    event OnResourceAdd(Resource: JsonObject)

    event OnResourceChange(Resource: JsonObject)

    event OnResourceRemove(Resource: JsonObject)

    event OnResourcesSet(Resources: JsonArray)

    event OnSelect(Selection: JsonObject)

    event OnUnSelect(Selection: JsonObject)

    event OnWindowResize(ViewObject: JsonObject)

    /// <summary>
    /// Adds a new event to the calendar.
    /// 
    /// https://fullcalendar.io/docs/Calendar-addEvent
    /// </summary>
    /// <param name="EventArray">The event to add to the calendar.</param>
    procedure AddEvent(EventObject: JsonObject)

    /// <summary>
    /// Adds new events to the calendar.
    /// 
    /// https://fullcalendar.io/docs/Calendar-addEvent
    /// </summary>
    /// <param name="EventArray">The events to add to the calendar.</param>
    procedure AddEvents(EventArray: JsonArray)

    /// <summary>
    /// Adds a new event source to the calendar.
    /// 
    /// https://fullcalendar.io/docs/Calendar-addEventSource
    /// </summary>
    /// <param name="EventSource">The eventSource to add to the calendar.</param>
    procedure AddEventSource(EventSource: JsonObject)

    /// <summary>
    /// Adds new event sources to the calendar.
    /// 
    /// https://fullcalendar.io/docs/Calendar-addEventSource
    /// </summary>
    /// <param name="EventSources">The eventSources to add to the calendar.</param>
    procedure AddEventSources(EventSources: JsonArray)

    /// <summary>
    /// Allows programmatic rendering of a new resource on the calendar after the initial set of resources has already been displayed.
    /// 
    /// https://fullcalendar.io/docs/addResource
    /// </summary>
    /// <param name="ResourceObject">The resource to add to the calendar.</param>
    procedure AddResource(ResourceObject: JsonObject)

    /// <summary>
    /// Allows programmatic rendering of a new resource on the calendar after the initial set of resources has already been displayed.
    /// 
    /// https://fullcalendar.io/docs/addResource
    /// </summary>
    /// <param name="ResourceArray">The resources to add to the calendar.</param>
    procedure AddResources(ResourceArray: JsonArray)

    /// <summary>
    /// Determines how an event’s duration should be mutated when it is dragged from a timed section to an all-day section and vice versa.
    /// 
    /// https://fullcalendar.io/docs/allDayMaintainDuration
    /// </summary>
    /// <param name="Value"></param>
    procedure AllDayMaintainDuration(Value: Boolean)

    /// <summary>
    /// Sets the width-to-height aspect ratio of the calendar.
    /// 
    /// https://fullcalendar.io/docs/aspectRatio
    /// </summary>
    /// <param name="Ratio">The width-to-height aspect ratio of the calendar.</param>
    procedure AspectRatio(Ratio: Text)

    /// <summary>
    /// Emphasizes certain time slots on the calendar. By default, Monday-Friday, 9am-5pm.
    /// 
    /// https://fullcalendar.io/docs/businessHours
    /// </summary>
    /// <param name="Value"></param>
    procedure BusinessHours(Value: Boolean)

    /// <summary>
    /// Emphasizes certain time slots on the calendar. By default, Monday-Friday, 9am-5pm.
    /// 
    /// https://fullcalendar.io/docs/businessHours
    /// </summary>
    /// <param name="Value"></param>
    procedure BusinessHours(Value: JsonObject)

    /// <summary>
    /// Emphasizes certain time slots on the calendar. By default, Monday-Friday, 9am-5pm.
    /// 
    /// https://fullcalendar.io/docs/businessHours
    /// </summary>
    /// <param name="Value"></param>
    procedure BusinessHours(Value: JsonArray)

    /// <summary>
    /// Icons that will be displayed in buttons of the headerToolbar/footerToolbar.
    /// 
    /// https://fullcalendar.io/docs/buttonIcons
    /// </summary>
    /// <param name="Icons">Icons that will be displayed in buttons of the headerToolbar/footerToolbar.</param>
    procedure ButtonIcons(Icons: JsonObject)

    /// <summary>
    /// Text that will be displayed on buttons of the headerToolbar/footerToolbar.
    /// 
    /// https://fullcalendar.io/docs/buttonText
    /// </summary>
    /// <param name="Text">Text that will be displayed on buttons of the headerToolbar/footerToolbar.</param>
    procedure ButtonText(Text: JsonObject)

    /// <summary>
    /// Sets the height of the view area of the calendar.
    /// 
    /// https://fullcalendar.io/docs/contentHeight
    /// </summary>
    /// <param name="Height">The height of the view area of the calendar.</param>
    procedure ContentHeight(Height: Text)

    /// <summary>
    /// Creates the Scheduler.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Defines custom buttons that can be used in the headerToolbar/footerToolbar.
    /// 
    /// https://fullcalendar.io/docs/customButtons
    /// </summary>
    /// <param name="Buttons">Custom buttons that can be used in the headerToolbar/footerToolbar.</param>
    procedure CustomButtons(Buttons: JsonObject)

    /// <summary>
    /// Determines the text that will be displayed on the calendar’s column headings.
    /// 
    /// https://fullcalendar.io/docs/dayHeaderFormat
    /// </summary>
    /// <param name="Format">The text that will be displayed on the calendar’s column headings.</param>
    procedure DayHeaderFormat(Format: JsonObject)

    /// <summary>
    /// Whether the day headers should appear. For the Month, TimeGrid, and DayGrid views.
    /// 
    /// https://fullcalendar.io/docs/dayHeaders
    /// </summary>
    /// <param name="Show"></param>
    procedure DayHeaders(Show: Boolean)

    /// <summary>
    /// The max number of stacked event levels within a given day. This includes the +more link if present. The rest will show up in a popover.
    /// 
    /// https://fullcalendar.io/docs/dayMaxEventRows
    /// </summary>
    /// <param name="Value"></param>
    procedure DayMaxEventRows(Value: Boolean)

    /// <summary>
    /// The max number of stacked event levels within a given day. This includes the +more link if present. The rest will show up in a popover.
    /// 
    /// https://fullcalendar.io/docs/dayMaxEventRows
    /// </summary>
    /// <param name="Value"></param>
    procedure DayMaxEventRows(Value: Integer)

    /// <summary>
    /// The max number of events within a given day, not counting the +more link. The rest will show up in a popover.
    /// 
    /// https://fullcalendar.io/docs/dayMaxEvents
    /// </summary>
    /// <param name="Value"></param>
    procedure DayMaxEvents(Value: Boolean)

    /// <summary>
    /// The max number of events within a given day, not counting the +more link. The rest will show up in a popover.
    /// 
    /// https://fullcalendar.io/docs/dayMaxEvents
    /// </summary>
    /// <param name="Value"></param>
    procedure DayMaxEvents(Value: Integer)

    /// <summary>
    /// If specified, when the calendar gets narrow enough where day cells can no longer meet their dayMinWidth, horizontal scrollbars will appear.
    /// 
    /// https://fullcalendar.io/docs/dayMinWidth
    /// </summary>
    /// <param name="MinWidth"></param>
    procedure DayMinWidth(MinWidth: Integer)

    /// <summary>
    /// Determines the date format of title of the popover created by the moreLinkClick option.
    /// 
    /// https://fullcalendar.io/docs/dayPopoverFormat
    /// </summary>
    /// <param name="Format">The date format of title of the popover created by the moreLinkClick option.</param>
    procedure DayPopoverFormat(Format: JsonObject)

    /// <summary>
    /// Determines the default value for each Event Object’s allDay property when it is unspecified.
    /// 
    /// https://fullcalendar.io/docs/defaultAllDay
    /// </summary>
    /// <param name="Value"></param>
    procedure DefaultAllDay(Value: Boolean)

    /// <summary>
    /// A fallback duration for all-day Event Objects without a specified end value.
    /// 
    /// https://fullcalendar.io/docs/defaultAllDayEventDuration
    /// </summary>
    /// <param name="Duration"></param>
    procedure DefaultAllDayEventDuration(Duration: JsonObject)

    /// <summary>
    /// The separator text used for date-formatting ranges throughout the API.
    /// This calendar-wide setting affects settings that render date ranges, like <c>EventTimeFormat</c>. The default will look something like 2:00pm - 3:00pm.
    /// If you want to customize the title in the toolbar, use <c>TitleRangeSeparator</c> instead.
    ///
    /// https://fullcalendar.io/docs/defaultRangeSeparator
    /// </summary>
    /// <param name="Separator">The separator text used for date-formatting ranges throughout the API.</param>
    procedure DefaultRangeSeparator(Separator: Text)

    /// <summary>
    /// A fallback duration for timed Event Objects without a specified end value.
    /// 
    /// https://fullcalendar.io/docs/defaultTimedEventDuration
    /// </summary>
    /// <param name="Duration"></param>
    procedure DefaultTimedEventDuration(Duration: Text)

    /// <summary>
    /// Restores the container element to the state before FullCalendar was initialized.
    /// Removes elements, events handlers, and internal data.
    /// 
    /// https://fullcalendar.io/docs/destroy
    /// </summary>
    procedure Destroy()

    /// <summary>
    /// The direction that elements in the calendar are rendered. Either left-to-right or right-to-left.
    /// 
    /// https://fullcalendar.io/docs/direction
    /// </summary>
    /// <param name="Direction">The direction that elements in the calendar are rendered.</param>
    procedure Direction(Direction: Text)

    /// <summary>
    /// Whether or not to display an event’s end time.
    /// 
    /// https://fullcalendar.io/docs/displayEventEnd
    /// </summary>
    /// <param name="Value"></param>
    procedure DisplayEventEnd(Value: Boolean)

    /// <summary>
    /// Whether or not to display the text for an event’s date/time.
    /// 
    /// https://fullcalendar.io/docs/displayEventTime
    /// </summary>
    /// <param name="Value"></param>
    procedure DisplayEventTime(Value: Boolean)

    /// <summary>
    /// Time it takes for an event to revert to its original position after an unsuccessful drag.
    /// 
    /// https://fullcalendar.io/docs/dragRevertDuration
    /// </summary>
    /// <param name="Duration">Time to revert in ms.</param>
    procedure DragRevertDuration(Duration: Integer)

    /// <summary>
    /// Whether to automatically scroll the scroll-containers during event drag-and-drop and date selecting.
    /// 
    /// https://fullcalendar.io/docs/dragScroll
    /// </summary>
    /// <param name="Value"></param>
    procedure DragScroll(Value: Boolean)

    /// <summary>
    /// Determines if external draggable elements or events from other calendars can be dropped onto the calendar.
    /// 
    /// https://fullcalendar.io/docs/droppable
    /// </summary>
    /// <param name="Value"></param>
    procedure Droppable(Value: Boolean)

    /// <summary>
    /// Determines whether the events on the calendar can be modified.
    /// 
    /// https://fullcalendar.io/docs/editable
    /// </summary>
    /// <param name="Value"></param>
    procedure Editable(Value: Boolean)

    /// <summary>
    /// Sets the background color for all events on the calendar.
    /// You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
    /// 
    /// https://fullcalendar.io/docs/eventBackgroundColor
    /// </summary>
    /// <param name="Color">The background color for all events on the calendar.</param>
    procedure EventBackgroundColor(Color: Text)

    /// <summary>
    /// Sets the border color for all events on the calendar.
    /// You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
    /// 
    /// https://fullcalendar.io/docs/eventBorderColor
    /// </summary>
    /// <param name="Color">The border color for all events on the calendar.</param>
    procedure EventBorderColor(Color: Text)

    /// <summary>
    /// Sets the background and border colors for all events on the calendar.
    /// You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
    /// 
    /// https://fullcalendar.io/docs/eventColor
    /// </summary>
    /// <param name="Color">The background and border colors for all events on the calendar.</param>
    procedure EventColor(Color: Text)

    /// <summary>
    /// Controls which preset rendering style events use.
    /// 
    /// https://fullcalendar.io/docs/eventDisplay
    /// </summary>
    /// <param name="Display">The preset rendering style events use.</param>
    procedure EventDisplay(Display: Text)

    /// <summary>
    /// How many pixels the user’s mouse/touch must move before an event drag activates.
    /// 
    /// https://fullcalendar.io/docs/eventDragMinDistance
    /// </summary>
    /// <param name="Distance">The distance in pixel.</param>
    procedure EventDragMinDistance(Distance: Integer)

    /// <summary>
    /// Allow events’ durations to be editable through resizing.
    /// 
    /// https://fullcalendar.io/docs/eventDurationEditable
    /// </summary>
    /// <param name="Value"></param>
    procedure EventDurationEditable(Value: Boolean)

    /// <summary>
    /// For touch devices, the amount of time the user must hold down before an event becomes draggable.
    /// 
    /// https://fullcalendar.io/docs/eventLongPressDelay
    /// </summary>
    /// <param name="Delay">The amount of time (in ms) the user must hold down before an event becomes draggable.</param>
    procedure EventLongPressDelay(Delay: Integer)

    /// <summary>
    /// Whether the user can resize an event from its starting edge.
    /// 
    /// https://fullcalendar.io/docs/eventResizableFromStart
    /// </summary>
    /// <param name="Value"></param>
    procedure EventResizableFromStart(Value: Boolean)

    /// <summary>
    /// Determines whether the user can drag events between resources.
    /// 
    /// https://fullcalendar.io/docs/eventResourceEditable
    /// </summary>
    /// <param name="Value"></param>
    procedure EventResourceEditable(Value: Boolean)

    /// <summary>
    /// Allow events’ start times to be editable through dragging.
    /// 
    /// https://fullcalendar.io/docs/eventStartEditable
    /// </summary>
    /// <param name="Value"></param>
    procedure EventStartEditable(Value: Boolean)

    /// <summary>
    /// Sets the text color for all events on the calendar.
    /// You can use any of the CSS color formats such #f00, #ff0000, rgb(255,0,0), or red.
    /// 
    /// https://fullcalendar.io/docs/eventTextColor
    /// </summary>
    /// <param name="Color">The text color for all events on the calendar.</param>
    procedure EventTextColor(Color: Text)

    /// <summary>
    /// If the rows of a given view don't take up the entire height, they will expand to fit.
    /// 
    /// https://fullcalendar.io/docs/expandRows
    /// </summary>
    /// <param name="Expand"></param>
    procedure ExpandRows(Expand: Boolean)

    /// <summary>
    /// When this setting is activated, only resources that have associated events will be displayed.
    /// 
    /// https://fullcalendar.io/docs/filterResourcesWithEvents
    /// </summary>
    /// <param name="Filter"></param>
    procedure FilterResourcesWithEvents(Filter: Boolean)

    /// <summary>
    /// The day that each week begins.
    /// 
    /// https://fullcalendar.io/docs/firstDay
    /// </summary>
    /// <param name="Day">The day that each week begins (Sunday=0).</param>
    procedure FirstDay(Day: Integer)

    /// <summary>
    /// A flag to force assignment of an event’s end if it is unspecified.
    /// 
    /// https://fullcalendar.io/docs/forceEventDuration
    /// </summary>
    /// <param name="Value"></param>
    procedure ForceEventDuration(Value: Boolean)

    /// <summary>
    /// Defines the controls at the bottom of the calendar.
    /// This settings accepts the same exact values as the <c>HeaderToolbar</c> option.
    /// 
    /// https://fullcalendar.io/docs/footerToolbar
    /// </summary>
    /// <param name="Footer">The controls at the bottom of the calendar.</param>
    procedure FooterToolbar(Footer: JsonObject)

    /// <summary>
    /// Moves the calendar to an arbitrary date.
    /// 
    /// https://fullcalendar.io/docs/Calendar-gotoDate
    /// </summary>
    /// <param name="Date">The date to go to.</param>
    procedure GotoDate(Date: Date)

    /// <summary>
    /// Whether to automatically resize the calendar when the browser window resizes.
    /// 
    /// https://fullcalendar.io/docs/handleWindowResize
    /// </summary>
    /// <param name="WindowResize"></param>
    procedure HandleWindowResize(WindowResize: Boolean)

    /// <summary>
    /// Defines the buttons and title at the top of the calendar.
    /// An object can be supplied with properties start/center/end or left/center/right. These properties contain strings with comma/space separated values. Values separated by a comma will be displayed adjacently. Values separated by a space will be displayed with a small gap in between.
    /// 
    /// https://fullcalendar.io/docs/headerToolbar
    /// </summary>
    /// <param name="Header">The buttons and title at the top of the calendar.</param>
    procedure HeaderToolbar(Header: JsonObject)

    /// <summary>
    /// Sets the height of the entire calendar, including header and footer.
    /// 
    /// https://fullcalendar.io/docs/height
    /// </summary>
    /// <param name="Height">The height of the entire calendar, including header and footer.</param>
    procedure Height(Height: Text)

    /// <summary>
    /// Exclude certain days-of-the-week from being displayed.
    /// </summary>
    /// <param name="Days">Array of day-of-week indices to hide. Each index is zero-base (Sunday=0) and ranges from 0-6. Example:</param>
    procedure HiddenDays(Days: JsonArray)

    /// <summary>
    /// Moves the calendar forward/backward an arbitrary amount of time.
    /// 
    /// https://fullcalendar.io/docs/Calendar-incrementDate
    /// </summary>
    /// <param name="Increment">The date increment to move to.</param>
    procedure IncrementDate(Increment: JsonObject)

    /// <summary>
    /// Sets the localization of the calendar.
    /// </summary>
    /// <param name="Locale">The localization code to set.</param>
    procedure Locale(Locale: Text)

    /// <summary>
    /// For touch devices, the amount of time the user must hold down before an event becomes draggable or a date becomes selectable.
    /// 
    /// https://fullcalendar.io/docs/longPressDelay
    /// </summary>
    /// <param name="Delay">The amount of time (in ms) the user must hold down before an event becomes draggable or a date becomes selectable.</param>
    procedure LongPressDelay(Delay: Integer)

    /// <summary>
    /// Determines what happens upon a day heading nav-link click.
    /// 
    /// https://fullcalendar.io/docs/navLinkDayClick
    /// </summary>
    /// <param name="Value"></param>
    procedure NavLinkDayClick(Value: Text)

    /// <summary>
    /// Determines if day names and week names are clickable.
    /// 
    /// https://fullcalendar.io/docs/navLinks
    /// </summary>
    /// <param name="Value"></param>
    procedure NavLinks(Value: Boolean)

    /// <summary>
    /// Determines what happens upon a week-number nav-link click.
    /// 
    /// https://fullcalendar.io/docs/navLinkWeekClick
    /// </summary>
    /// <param name="Value"></param>
    procedure NavLinkWeekClick(Value: Text)

    /// <summary>
    /// Moves the calendar one step forward (by a month or week for example).
    /// 
    /// https://fullcalendar.io/docs/Calendar-next
    /// </summary>
    procedure Next()

    /// <summary>
    /// When an event’s end time spans into another day, the minimum time it must be in order for it to render as if it were on that day.
    /// 
    /// https://fullcalendar.io/docs/nextDayThreshold
    /// </summary>
    /// <param name="Threshold"></param>
    procedure NextDayThreshold(Threshold: Text)

    /// <summary>
    /// Moves the calendar forward one year.
    /// 
    /// https://fullcalendar.io/docs/Calendar-nextYear
    /// </summary>
    procedure NextYear()

    /// <summary>
    /// Explicitly sets the “today” date of the calendar. This is the day that is normally highlighted in yellow.
    /// 
    /// https://fullcalendar.io/docs/now
    /// </summary>
    /// <param name="Date"></param>
    procedure Now(Date: Date)

    /// <summary>
    /// Explicitly sets the “today” date of the calendar. This is the day that is normally highlighted in yellow.
    /// 
    /// https://fullcalendar.io/docs/now
    /// </summary>
    /// <param name="Date"></param>
    procedure Now(Date: Text)

    /// <summary>
    /// Whether or not to display a marker indicating the current time.
    /// 
    /// https://fullcalendar.io/docs/nowIndicator
    /// </summary>
    /// <param name="Value"></param>
    procedure NowIndicator(Value: Boolean)

    /// <summary>
    /// Moves the calendar one step back.
    /// 
    /// https://fullcalendar.io/docs/Calendar-prev
    /// </summary>
    procedure Prev()

    /// <summary>
    /// Moves the calendar back one year.
    /// 
    /// https://fullcalendar.io/docs/Calendar-prevYear
    /// </summary>
    procedure PrevYear()

    /// <summary>
    /// When to render multiple asynchronous event sources in an individual or batched manner.
    /// 
    /// https://fullcalendar.io/docs/progressiveEventRendering
    /// </summary>
    /// <param name="Value"></param>
    procedure ProgressiveEventRendering(Value: Boolean)

    /// <summary>
    /// Causes the resource data to be fetched and freshly rerendered.
    /// 
    /// https://fullcalendar.io/docs/refetchResources
    /// </summary>
    procedure RefetchResources()

    /// <summary>
    /// Will initially render a calendar, or if it is already rendered, will rerender it.
    /// 
    /// https://fullcalendar.io/docs/render
    /// </summary>
    procedure Render()

    /// <summary>
    /// Determines the ordering of the resource list.
    /// 
    /// https://fullcalendar.io/docs/resourceOrder
    /// </summary>
    /// <param name="Order">The ordering of the resource list.</param>
    procedure ResourceOrder(Order: Text)

    /// <summary>
    /// Determines how far forward the scroll pane is initially scrolled.
    /// 
    /// https://fullcalendar.io/docs/scrollTime
    /// </summary>
    /// <param name="Time"></param>
    procedure ScrollTime(Time: Text)

    /// <summary>
    /// Programatically scroll the current view to the given time.
    /// 
    /// https://fullcalendar.io/docs/scrollToTime
    /// </summary>
    /// <param name="Time">The time to scroll to.</param>
    procedure ScrollToTime(Time: JsonObject)

    /// <summary>
    /// A method for programmatically selecting a period of time.
    /// 
    /// https://fullcalendar.io/docs/Calendar-select
    /// </summary>
    /// <param name="StartDate"></param>
    procedure Select(StartDate: Date)

    /// <summary>
    /// A method for programmatically selecting a period of time.
    /// 
    /// https://fullcalendar.io/docs/Calendar-select
    /// </summary>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    procedure Select(StartDate: Date; EndDate: Date)

    /// <summary>
    /// A method for programmatically selecting a period of time.
    /// 
    /// https://fullcalendar.io/docs/Calendar-select
    /// </summary>
    /// <param name="Date"></param>
    procedure Select(Date: JsonObject)

    /// <summary>
    /// Allows a user to highlight multiple days or timeslots by clicking and dragging.
    /// 
    /// https://fullcalendar.io/docs/selectable
    /// </summary>
    /// <param name="Value"></param>
    procedure Selectable(Value: Boolean)

    /// <summary>
    /// Exact programmatic control over where the user can select.
    /// 
    /// https://fullcalendar.io/docs/selectAllow
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectAllow(Value: Text)

    /// <summary>
    /// Limits user selection to certain windows of time.
    /// 
    /// https://fullcalendar.io/docs/selectConstraint
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectConstraint(Value: Text)

    /// <summary>
    /// Limits user selection to certain windows of time.
    /// 
    /// https://fullcalendar.io/docs/selectConstraint
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectConstraint(Value: JsonObject)

    /// <summary>
    /// For touch devices, the amount of time the user must hold down before a date becomes selectable.
    /// 
    /// https://fullcalendar.io/docs/selectLongPressDelay
    /// </summary>
    /// <param name="Delay">The amount of time (in ms) the user must hold down before a date becomes selectable.</param>
    procedure SelectLongPressDelay(Delay: Integer)

    /// <summary>
    /// The minimum distance the user’s mouse must travel after a mousedown, before a selection is allowed.
    /// 
    /// https://fullcalendar.io/docs/selectMinDistance
    /// </summary>
    /// <param name="Distance"></param>
    procedure SelectMinDistance(Distance: Integer)

    /// <summary>
    /// Whether to draw a “placeholder” event while the user is dragging.
    /// 
    /// https://fullcalendar.io/docs/selectMirror
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectMirror(Value: Boolean)

    /// <summary>
    /// Determines whether the user is allowed to select periods of time that are occupied by events.
    /// 
    /// https://fullcalendar.io/docs/selectOverlap
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectOverlap(Value: Boolean)

    /// <summary>
    /// Determines whether the user is allowed to select periods of time that are occupied by events.
    /// 
    /// https://fullcalendar.io/docs/selectOverlap
    /// </summary>
    /// <param name="Value"></param>
    procedure SelectOverlap(Value: Text)

    /// <summary>
    /// The frequency for displaying time slots.
    /// 
    /// https://fullcalendar.io/docs/slotDuration
    /// </summary>
    /// <param name="Duration"></param>
    procedure SlotDuration(Duration: Text)

    /// <summary>
    /// Determines the text that will be displayed within a time slot.
    /// 
    /// https://fullcalendar.io/docs/slotLabelFormat
    /// </summary>
    /// <param name="Format">The text that will be displayed within a time slot.</param>
    procedure SlotLabelFormat(Format: JsonObject)

    /// <summary>
    /// Determines the text that will be displayed within a time slot.
    /// 
    /// https://fullcalendar.io/docs/slotLabelFormat
    /// </summary>
    /// <param name="Format">The text that will be displayed within a time slot.</param>
    procedure SlotLabelFormat(Format: JsonArray)

    /// <summary>
    /// The frequency that the time slots should be labelled with text.
    /// 
    /// https://fullcalendar.io/docs/slotLabelInterval
    /// </summary>
    /// <param name="Interval"></param>
    procedure SlotLabelInterval(Interval: Text)

    /// <summary>
    /// Determines the last time slot that will be displayed for each day. 
    /// In line with the discussion about the Event object, it is important to stress that this should be specified as an exclusive end time.
    /// 
    /// https://fullcalendar.io/docs/slotMaxTime
    /// </summary>
    /// <param name="MaxTime">The last time slot that will be displayed for each day. </param>
    procedure SlotMaxTime(MaxTime: Text)

    /// <summary>
    /// Determines the first time slot that will be displayed for each day.
    /// 
    /// https://fullcalendar.io/docs/slotMinTime
    /// </summary>
    /// <param name="MinTime">The first time slot that will be displayed for each day.</param>
    procedure SlotMinTime(MinTime: Text)

    /// <summary>
    /// The time interval at which a dragged event will snap to the time axis. Also affects the granularity at which selections can be made.
    /// 
    /// https://fullcalendar.io/docs/snapDuration
    /// </summary>
    /// <param name="Duration">The time interval at which a dragged event will snap to the time axis.</param>
    procedure SnapDuration(Duration: Text)

    /// <summary>
    /// Whether to fix the view’s horizontal scrollbar to the bottom of the viewport while scrolling.
    /// 
    /// https://fullcalendar.io/docs/stickyFooterScrollbar
    /// </summary>
    /// <param name="Sticky"></param>
    procedure StickyFooterScrollbar(Sticky: Boolean)

    /// <summary>
    /// Whether to fix the view’s horizontal scrollbar to the bottom of the viewport while scrolling.
    /// 
    /// https://fullcalendar.io/docs/stickyFooterScrollbar
    /// </summary>
    /// <param name="Sticky"></param>
    procedure StickyFooterScrollbar(Sticky: Text)

    /// <summary>
    /// Whether to fix the date-headers at the top of the calendar to the viewport while scrolling.
    /// 
    /// https://fullcalendar.io/docs/stickyHeaderDates
    /// </summary>
    /// <param name="Sticky"></param>
    procedure StickyHeaderDates(Sticky: Boolean)

    /// <summary>
    /// Whether to fix the date-headers at the top of the calendar to the viewport while scrolling.
    /// 
    /// https://fullcalendar.io/docs/stickyHeaderDates
    /// </summary>
    /// <param name="Sticky"></param>
    procedure StickyHeaderDates(Sticky: Text)

    /// <summary>
    /// Determines the text that will be displayed in the headerToolbar's title.
    /// 
    /// https://fullcalendar.io/docs/titleFormat
    /// </summary>
    /// <param name="Format">The text that will be displayed in the headerToolbar's title.</param>
    procedure TitleFormat(Format: JsonObject)

    /// <summary>
    /// Determines the separator text when formatting the date range in the toolbar title.
    /// 
    /// https://fullcalendar.io/docs/titleRangeSeparator
    /// </summary>
    /// <param name="Separator">The separator text when formatting the date range in the toolbar title.</param>
    procedure TitleRangeSeparator(Separator: Text)

    /// <summary>
    /// Moves the calendar to the current date.
    /// 
    /// https://fullcalendar.io/docs/Calendar-today
    /// </summary>
    procedure Today()

    /// <summary>
    /// A method for programmatically clearing the current selection.
    /// 
    /// https://fullcalendar.io/docs/Calendar-unselect
    /// </summary>
    procedure Unselect()

    /// <summary>
    /// Whether clicking elsewhere on the page will cause the current selection to be cleared.
    /// 
    /// https://fullcalendar.io/docs/unselectAuto
    /// </summary>
    /// <param name="Value"></param>
    procedure UnselectAuto(Value: Boolean)

    /// <summary>
    /// A way to specify elements that will ignore the unselectAuto option.
    /// 
    /// https://fullcalendar.io/docs/unselectCancel
    /// </summary>
    /// <param name="Value"></param>
    procedure UnselectCancel(Value: Text)

    /// <summary>
    /// Immediately forces the calendar to readjusts its size.
    /// 
    /// https://fullcalendar.io/docs/updateSize
    /// </summary>
    procedure UpdateSize()

    /// <summary>
    /// Whether to include Saturday/Sunday columns in any of the calendar views.
    /// 
    /// https://fullcalendar.io/docs/weekends
    /// </summary>
    /// <param name="Weekend"></param>
    procedure Weekends(Value: Boolean)

    /// <summary>
    /// The method for calculating week numbers that are displayed with the weekNumbers setting.
    /// 
    /// https://fullcalendar.io/docs/weekNumberCalculation
    /// </summary>
    /// <param name="Value"></param>
    procedure WeekNumberCalculation(Value: Text)

    /// <summary>
    /// Controls the week number text.
    /// 
    /// https://fullcalendar.io/docs/weekNumberFormat
    /// </summary>
    /// <param name="Format"></param>
    procedure WeekNumberFormat(Format: JsonObject)

    /// <summary>
    /// Determines if week numbers should be displayed on the calendar.
    /// 
    /// https://fullcalendar.io/docs/weekNumbers
    /// </summary>
    /// <param name="Value"></param>
    procedure WeekNumbers(Value: Boolean)

    /// <summary>
    /// The heading text for week numbers. Also affects weeks in date formatting.
    /// 
    /// https://fullcalendar.io/docs/weekText
    /// </summary>
    /// <param name="text">The heading text for week numbers.</param>
    procedure WeekText(Text: Text)

    /// <summary>
    /// The time the calendar will wait to adjust its size after a window resize occurs, in milliseconds.
    /// 
    /// https://fullcalendar.io/docs/windowResizeDelay
    /// </summary>
    /// <param name="Delay"></param>
    procedure WindowResizeDelay(Delay: Integer)
}