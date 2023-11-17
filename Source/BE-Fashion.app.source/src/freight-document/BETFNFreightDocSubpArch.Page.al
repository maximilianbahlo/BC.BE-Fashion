/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5407857 "BET FN Freight Doc Subp Arch"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Freight Doc Ln Arch";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                    ToolTip = 'Specifies the Source Type Name.';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight.';
                }
                field("Destination No."; Rec."Destination No.")
                {
                    ToolTip = 'Specifies the Destination No.';
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    ToolTip = 'Specifies the Destination Name.';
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
                    ToolTip = 'Specifies the Logistic Document No.';
                }
                field("Logistic Document posted"; Rec."Logistic Document posted")
                {
                    ToolTip = 'Specifies if the Logistic Document is posted.';
                }
                field("Posted Logistic Document"; Rec."Posted Logistic Document")
                {
                    ToolTip = 'Specifies the Posted Logistic Document No.';
                }
                field("Error by Posting"; Rec."Error by Posting")
                {
                    ToolTip = 'Specifies "Error by Posting".';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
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
                    FreightDocumentMgt_LC.OpenSourceDocumentArchive(Rec);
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
                    FreightDocumentMgt_LC.OpenLogisticDocumentArchive(Rec);
                end;
            }
        }
    }
}

