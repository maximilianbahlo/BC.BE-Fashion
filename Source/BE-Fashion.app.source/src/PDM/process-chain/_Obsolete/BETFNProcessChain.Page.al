/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232647 "BET FN Process Chain"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Process Chain';
    DataCaptionExpression = ProcessChainLbl;
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Process Chain Header";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed due to Process Chain Otimization';
    ObsoleteTag = '26.0';


    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                group(Control1117300009)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        Importance = Promoted;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Assigned Order No."; Rec."Assigned Order No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                }
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("Procedure Template PDM"; Rec."Procedure Template PDM")
                    {
                        Importance = Promoted;
                    }
                    field("Procedure Template Shipment"; Rec."Procedure Template Shipment")
                    {
                        Importance = Promoted;
                    }
                }
            }
            part(Control1117300008; "BET FN Process Chain Subpage")
            {
                SubPageLink = "Process Chain No." = field("No.");
                SubPageView = sorting("Process Chain No.", "Item No.", "Line No.");
            }
        }
    }

    actions
    {
    }

    var
        ProcessChainLbl: Label 'Process Chain';
}

