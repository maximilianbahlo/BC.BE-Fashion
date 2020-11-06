/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407870 "Prod. BOM Version Lines Ext" extends "Production BOM Version Lines"
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("Will Be Provided"; "Will Be Provided")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Will Be Provided.';
            }
        }
    }
}
