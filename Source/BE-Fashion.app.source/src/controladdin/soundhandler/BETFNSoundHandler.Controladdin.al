/// <summary>
/// Defines a control add-in to play back predefined sounds.
/// 
/// Modules: [controladdin]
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

    /// <summary>
    /// Plays a sound.
    /// </summary>
    /// <param name="AudioType">The AudioType to play.</param>
    procedure Play(AudioType: Enum "BET FN BET FN AudioType")
}
