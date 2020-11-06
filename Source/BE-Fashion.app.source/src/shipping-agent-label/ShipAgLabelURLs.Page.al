/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5079434 "Ship. Ag. Label URL´s"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Shipment Agent Label URL´s';
    PageType = List;
    SourceTable = "Ship. Ag. Label URL";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(URL; URL)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the URL.';
                    ExtendedDatatype = URL;

                    trigger OnAssistEdit()
                    begin
                        ShipAgLabelMgt_GC.FolderSelection(URL, MaxStrLen(URL));
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        ShipAgLabelMgt_GC: Codeunit "Ship. Ag. Label Mgt.";
}

