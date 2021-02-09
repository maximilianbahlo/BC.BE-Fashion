/// <summary>
/// Defines a control add-in to set focus on a specific element.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN FocusHandler"
{
    RequestedHeight = 0;
    MinimumHeight = 0;
    MaximumHeight = 0;
    RequestedWidth = 0;
    MinimumWidth = 0;
    MaximumWidth = 0;
    VerticalStretch = false;
    VerticalShrink = false;
    HorizontalStretch = false;
    HorizontalShrink = false;
    Scripts = 'src/controladdin/global.js',
            'src/controladdin/focushandler/Script/main.js',
            'src/controladdin/focushandler/Script/interface.js';
    // StyleSheets = 'src/controladdstyle.css';
    // StartupScript = 'startupScript.js';
    // RecreateScript = 'recreateScript.js';
    // RefreshScript = 'refreshScript.js';

    /// <summary>
    /// Sets the focus on a specific element.
    /// </summary>
    /// <param name="ElementId">The id or the caption of the element to focus on.</param>
    procedure Focus(ElementId: Text)
}