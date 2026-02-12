page 5407638 "BET FN Shpg Stations Rel Rpts"
{
    Caption = 'Shpg Stations Rel Rpts';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "BET FN Shpg Stations Rel Rpt";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(ShippingStationsRelatedReports)
            {
                field("Shipping Station Code"; Rec."Shipping Station Code")
                {
                }
                field("Shipping Station Description"; Rec."Shipping Station Description")
                {
                }
                field("Report ID"; Rec."Report ID")
                {
                }
                field("Report Caption"; Rec."Report Caption")
                {
                }
                field("Printer Name"; Rec.Printer)
                {
                    LookupPageId = Printers;
                }

            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
    begin
        BETFNShpgStatFunction.CheckShippingStationFeature();
    end;

}