/// <summary>
/// Defines the availabel shipping agent label file types.
///  
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079211 "BET FN Shpg Agt Lbl File Type"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// File type PDF.
    /// </summary>
    value(0; PDF)
    {
        Caption = 'PDF';
    }

    /// <summary>
    /// File type GIF.
    /// </summary>
    value(1; GIF)
    {
        Caption = 'GIF';
    }

    /// <summary>
    /// File type JPG.
    /// </summary>
    value(2; JPG)
    {
        Caption = 'JPG';
    }

    /// <summary>
    /// File type PNG.
    /// </summary>
    value(3; PNG)
    {
        Caption = 'PNG';
    }

    /// <summary>
    /// File type ZPL.
    /// </summary>
    value(4; ZPL)
    {
        Caption = 'ZPL';
    }

    /// <summary>
    /// File type ZPL2.
    /// </summary>
    value(5; ZPL2)
    {
        Caption = 'ZPL2';
    }
}
