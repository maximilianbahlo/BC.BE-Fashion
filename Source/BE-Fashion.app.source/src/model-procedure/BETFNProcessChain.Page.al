/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232647 "BET FN Process Chain"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Process Chain';
    DataCaptionExpression = ProcessChainLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Process Chain Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                group(Control1117300009)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Assigned Order No."; Rec."Assigned Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Assigned Order No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                }
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("Procedure Template PDM"; Rec."Procedure Template PDM")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Procedure Template PDM.';
                        Importance = Promoted;
                    }
                    field("Procedure Template Shipment"; Rec."Procedure Template Shipment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Procedure Template Shipment.';
                        Importance = Promoted;
                    }
                }
            }
            part(Control1117300008; "BET FN Process Chain Subpage")
            {
                ApplicationArea = All;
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

