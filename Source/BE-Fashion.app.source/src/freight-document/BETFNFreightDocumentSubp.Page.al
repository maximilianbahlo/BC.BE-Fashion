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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                    ToolTip = 'Specifies the Source Type Name.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Destination No."; Rec."Destination No.")
                {
                    ToolTip = 'Specifies the Destination No.';
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    ToolTip = 'Specifies the Destination Name.';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Logistic Document"; Rec."Logistic Document")
                {
                    ToolTip = 'Specifies the Logistic Document.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Source Document")
            {
                Caption = 'Open Source Document';
                ToolTip = 'Open Source Document';
                Image = OpenWorksheet;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                begin
                    FreightDocumentMgt_LC.OpenSourceDocument(Rec);
                end;
            }
            action("Open Logistic Document")
            {
                Caption = 'Open Logistic Document';
                ToolTip = 'Open Logistic Document';
                Image = OpenJournal;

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

