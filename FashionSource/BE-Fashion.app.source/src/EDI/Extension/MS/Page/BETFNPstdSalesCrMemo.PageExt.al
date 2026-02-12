/// <summary>
/// [cronus-page-extensions]
/// Modules: [email]
/// </summary>
pageextension 5079304 "BET FN Pstd Sales Cr Memo" extends "Posted Sales Credit Memo"
{

    actions
    {
        addfirst(processing)
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';

                action("BET FN Create OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT INVOIC';
                    ToolTip = 'Create OUT INVOIC';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                    begin
                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Cr.Memo Header", 0, Rec."No.",
                                        BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }

                action("BET FN Mailing Entries")
                {
                    ApplicationArea = All;
                    Caption = 'E - Mail Entries';
                    ToolTip = 'E - Mail Entries';
                    Image = Entries;
                    RunObject = page "BET FN Email Document Entries";
                    RunPageLink = "Source Type" = const(114), "Source SystemId" = field(SystemId);
                }
            }
        }
        addfirst(navigation)
        {
            group("BET FN EDI")
            {

                Caption = 'EDI';

                action("BET FN OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    ToolTip = 'OUT INVOIC';
                    Image = List;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(114),
                                  "Source Subtype" = const(0),
                                  "Source No." = field("No.");
                    RunPageView = sorting("Entry No.");
                }
            }
        }

        moveafter("BET FN Create OUT INVOIC"; Customer)

        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT INVOIC_Promoted"; "BET FN Create OUT INVOIC")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN OUT INVOIC_Promoted"; "BET FN OUT INVOIC")
            {
            }
        }
    }
}
