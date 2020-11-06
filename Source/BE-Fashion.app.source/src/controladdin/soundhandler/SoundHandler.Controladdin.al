/// <summary>
/// [controladdin]
/// Defines a control add-in to play back predefined sounds.
/// </summary>
controladdin "BET FN SoundHandler"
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
            'src/controladdin/soundhandler/script/main.js',
            'src/controladdin/soundhandler/script/audioTypes.js',
            'src/controladdin/soundhandler/script/soundlibrary.js',
            'src/controladdin/soundhandler/script/interface.js';
    // StyleSheets = 'style.css';
    // StartupScript = 'startupScript.js';
    // RecreateScript = 'recreateScript.js';
    // RefreshScript = 'refreshScript.js';

    /// <summary>
    /// Plays a sound.
    /// </summary>
    /// <param name="AudioType"></param>
    procedure Play(AudioType: Enum "BET FN AudioType")
}