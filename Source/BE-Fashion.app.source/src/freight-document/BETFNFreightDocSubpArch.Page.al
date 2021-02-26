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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type Name.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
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
                    Tooltip = 'Specifies the Logistic Document No.';
                }
                field("Logistic Document posted"; Rec."Logistic Document posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Logistic Document is posted.';
                }
                field("Posted Logistic Document"; Rec."Posted Logistic Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Logistic Document No.';
                }
                field("Error by Posting"; Rec."Error by Posting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Error by Posting".';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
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
                PromotedOnly = true;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                begin
                    FreightDocumentMgt_LC.OpenSourceDocumentArchive(Rec);
                end;
            }
            action("Open Logistic Document")
            {
                ApplicationArea = All;
                Caption = 'Open Logistic Document';
                Tooltip = 'Open Logistic Document';
                Image = OpenJournal;
                Promoted = true;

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

