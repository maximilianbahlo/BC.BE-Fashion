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

    event OnDateClick(Value: JsonObject)

    event OnDrop(Value: JsonObject)

    event OnEventClick(Value: JsonObject)

    event OnEventDragStart(Value: JsonObject)

    event OnEventDragStop(Value: JsonObject)

    event OnEventDrop(Value: JsonObject)

    event OnEventLeave(Value: JsonObject)

    event OnEventReceive(Value: JsonObject)

    event OnEventResize(Value: JsonObject)

    event OnEventResizeStart(Value: JsonObject)

    event OnEventResizeEnd(Value: JsonObject)

    event OnWindowResize(Value: JsonObject)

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
    /// The separator text used for date-formatting ranges throughout the API.
    /// This calendar-wide setting affects settings that render date ranges, like <c>EventTimeFormat</c>. The default will look something like 2:00pm - 3:00pm.
    /// If you want to customize the title in the toolbar, use <c>TitleRangeSeparator</c> instead.
    ///
    /// https://fullcalendar.io/docs/defaultRangeSeparator
    /// </summary>
    /// <param name="Separator">The separator text used for date-formatting ranges throughout the API.</param>
    procedure DefaultRangeSeparator(Separator: Text)

    /// <summary>
    /// Restores the container element to the state before FullCalendar was initialized.
    /// Removes elements, events handlers, and internal data.
    /// 
    /// https://fullcalendar.io/docs/destroy
    /// </summary>
    procedure Destroy()

    /// <summary>
    /// Defines the controls at the bottom of the calendar.
    /// This settings accepts the same exact values as the <c>HeaderToolbar</c> option.
    /// 
    /// https://fullcalendar.io/docs/footerToolbar
    /// </summary>
    /// <param name="Footer">The controls at the bottom of the calendar.</param>
    procedure FooterToolbar(Footer: JsonObject)

    /// <summary>
    /// Defines the buttons and title at the top of the calendar.
    /// An object can be supplied with properties start/center/end or left/center/right. These properties contain strings with comma/space separated values. Values separated by a comma will be displayed adjacently. Values separated by a space will be displayed with a small gap in between.
    /// 
    /// https://fullcalendar.io/docs/headerToolbar
    /// </summary>
    /// <param name="Header">The buttons and title at the top of the calendar.</param>
    procedure HeaderToolbar(Header: JsonObject)

    /// <summary>
    /// Will initially render a calendar, or if it is already rendered, will rerender it.
    /// 
    /// https://fullcalendar.io/docs/render
    /// </summary>
    procedure Render()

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
}