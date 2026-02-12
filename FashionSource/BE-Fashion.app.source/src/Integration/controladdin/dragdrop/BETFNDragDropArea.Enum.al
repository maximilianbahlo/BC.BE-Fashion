/// <summary>
/// Defines the areas where the DragDrop feature shall be used.
/// </summary>
enum 5079222 "BET FN DragDrop Area" implements "BET ADD DragDrop"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "BET ADD DragDrop" = "BET FN EDI DragDrop Management";

    /// <summary>
    /// Use the DragDrop area in EDI file browser.
    /// </summary>
    value(0; EDI)
    {
        Caption = 'EDI';
        Implementation = "BET ADD DragDrop" = "BET FN EDI DragDrop Management";
    }

    /// <summary>
    /// Use the DragDrop area in Fashion documents.
    /// </summary>
    value(1; "Fashion Documents")
    {
        Caption = 'External Documents';
        Implementation = "BET ADD DragDrop" = "BET FN FNDoc DragDrop Mgt";
    }
}