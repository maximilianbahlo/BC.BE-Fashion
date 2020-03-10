page 5079434 "Ship. Ag. Label URL´s"
{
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
                }
                field(URL; URL)
                {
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

