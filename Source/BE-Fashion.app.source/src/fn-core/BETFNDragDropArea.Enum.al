/// <summary>
/// Defines the areas where the DragDrop feature shall be used.
/// </summary>
enum 5079222 "BET FN DragDrop Area" implements "BET FN DragDrop"
{
    Extensible = true;

    /// <summary>
    /// Use the DragDrop area in EDI file browser.
    /// </summary>
    value(0; EDI)
    {
        Caption = 'EDI';
        Implementation = "BET FN DragDrop" = "BET FN EDI DragDrop Management";
    }

    /// <summary>
    /// Use the DragDrop area in Fashion documents.
    /// </summary>
    value(1; "Fashion Documents")
    {
        Caption = 'Fashion Documents';
        Implementation = "BET FN DragDrop" = "BET FN FNDoc DragDrop Mgt";
    }
}