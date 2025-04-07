/// <summary>
/// Defines the shipping agent label print types of PDF.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079213 "BET FN Shpg Agt Lbl PrtTyp PDF"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Windows defined program.
    /// </summary>
    value(0; "Windows Def. Prog.")
    {
        Caption = 'Windows Def. Prog.';
    }

    /// <summary>
    /// Adobe Acrobat.
    /// </summary>
    value(1; Acrobat)
    {
        Caption = 'Acrobat';
    }

    /// <summary>
    /// Ghostscript.
    /// </summary>
    value(2; Ghostscript)
    {
        Caption = 'Ghostscript';
    }

    /// <summary>
    /// Sumatra PDF.
    /// </summary>
    value(3; "Sumatra PDF")
    {
        Caption = 'Sumatra PDF';
    }
}
