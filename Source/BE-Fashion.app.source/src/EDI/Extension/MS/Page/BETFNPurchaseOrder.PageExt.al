pageextension 5079498 "BET FN Purchase Order" extends "Purchase Order"
{
    actions
    {
        addafter("BET FN Label Print Jobs")
        {
            action("BET FN OUT ORDERS")
            {
                ApplicationArea = All;
                Caption = 'OUT ORDERS';
                ToolTip = 'OUT ORDERS';
                Image = Document;
                RunObject = page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = const(38),
#pragma warning disable AL0603
                                  "Source Subtype" = field("Document Type"),
#pragma warning restore AL0603
                                  "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Source Subtype");
            }
        }
        addafter("BET FN Create Label Print Job")
        {

            action("BET FN Create OUT ORDERS Manual")
            {
                ApplicationArea = All;
                Caption = 'Create OUT ORDERS (Manual)';
                ToolTip = 'Create OUT ORDERS (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                    BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                begin
                    // [licensing]
                    CheckLicence();
                    BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Purchase Header", Rec."Document Type".AsInteger(), Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                end;
            }
        }
    }

    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
        exit(true);
    end;
}