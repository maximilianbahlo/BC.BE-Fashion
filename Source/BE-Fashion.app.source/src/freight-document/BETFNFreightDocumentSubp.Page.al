/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5079333 "BET FN Freight Document Subp"
{
    Caption = 'Lines';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Freight Document Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type Name.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Destination No."; Rec."Destination No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination No.';
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Name.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Logistic Document"; Rec."Logistic Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Logistic Document.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open Source Document")
            {
                ApplicationArea = All;
                Caption = 'Open Source Document';
                Tooltip = 'Open Source Document';
                Image = OpenWorksheet;
                Promoted = true;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                begin
                    FreightDocumentMgt_LC.OpenSourceDocument(Rec);
                end;
            }
            action("Open Logistic Document")
            {
                ApplicationArea = All;
                Caption = 'Open Logistic Document';
                Tooltip = 'Open Logistic Document';
                Image = OpenJournal;
                Promoted = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                begin
                    FreightDocumentMgt_LC.OpenLogisticDocument(Rec);
                end;
            }
        }
    }
}

