pageextension 5079499 "BET FN Sales Order" extends "Sales Order"
{
    actions
    {
        addlast("&Order Confirmation")
        {
            #region [edi]
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN Create OUT ORDRSP")
                {
                    AccessByPermission = tabledata "BET FN EDI Export Handler" = rim;
                    ApplicationArea = All;
                    Caption = 'Create OUT ORDRSP';
                    ToolTip = 'Create OUT ORDRSP';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Header", Rec."Document Type".AsInteger(), Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }
            }
            #endregion [edi]
        }

        addafter("BET FN Distribution")
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN OUT ORDRSP")
                {
                    AccessByPermission = tabledata "BET FN EDI Export Handler" = rim;
                    ApplicationArea = All;
                    Caption = 'OUT ORDRSP';
                    ToolTip = 'OUT ORDRSP';
                    Image = View;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(36),
#pragma warning disable AL0603
                    "Source Subtype" = field("Document Type"),
#pragma warning restore AL0603,
                                  "Source No." = field("No."),
                                  "EDI Document Type" = const("OUT ORDRSP");
                }
            }
        }
    }

    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
        exit(true);
    end;
}