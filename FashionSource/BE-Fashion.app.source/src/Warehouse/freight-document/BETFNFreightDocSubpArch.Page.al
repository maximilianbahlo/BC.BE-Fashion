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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Destination No."; Rec."Destination No.")
                {
                }
                field("Destination Name"; Rec."Destination Name")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Logistic Document"; Rec."Logistic Document")
                {
                }
                field("Logistic Document posted"; Rec."Logistic Document posted")
                {
                }
                field("Posted Logistic Document"; Rec."Posted Logistic Document")
                {
                }
                field("Error by Posting"; Rec."Error by Posting")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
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

