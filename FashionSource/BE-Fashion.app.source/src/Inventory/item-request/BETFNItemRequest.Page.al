/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
page 5232591 "BET FN Item Request"
{
    Caption = 'Item Request';
    PageType = Document;
    SourceTable = "BET FN Item Request Header";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Item Request Head Arch" = r,
                      tabledata "BET FN Item Request Setup" = r,
                      tabledata "BET FN Trans Order Rejection" = r,
                      tabledata "Matches" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    Visible = false;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(OrderDate; Rec."Order Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Status; Rec.Status)
                {
                    Importance = Promoted;
                    Style = "None";
                    StyleExpr = StatusStyleTxt;
                }
                field(LineAmountLCY; Rec."Line Amount (LCY)")
                {
                    Importance = Additional;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    Editable = false;
                    Style = Favorable;
                    Importance = Additional;
                    StyleExpr = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Contact informed"; Rec."Contact informed")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Importance = Additional;
                    Editable = true;
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ShowMandatory = SalespersonIsMandatory;
                }

                field(IsNewContact; Rec."Is New Contact")
                {
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        ContactFieldsMgt();
                    end;
                }

                field(ContactNo; Rec."Contact No.")
                {
                    Editable = ContactEditable;
                    Importance = Promoted;
                    ShowMandatory = not Rec."Is New Contact";

                    trigger OnValidate()
                    begin
                        ContactFieldsMgt();
                        CurrPage.SaveRecord();
                    end;
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    Importance = Promoted;
                    Style = StandardAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                group("")
                {
                    ShowCaption = false;
                    Visible = OptionalContactFieldsVisible;

                    field(FirstName; Rec."First Name")
                    {
                        Editable = ContactFieldsEditable;
                        ShowMandatory = true;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(Surname; Rec.Surname)
                    {
                        Editable = ContactFieldsEditable;
                        ShowMandatory = true;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(MiddleName; Rec."Middle Name")
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(Name2; Rec."Name 2")
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(Address; Rec.Address)
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Promoted;
                        ShowMandatory = AddressIsMandatory;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(Address2; Rec."Address 2")
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Additional;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(County; Rec.County)
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Standard;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(PostCode; Rec."Post Code")
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Promoted;
                        ShowMandatory = PostCodeIsMandatory;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(City; Rec.City)
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Promoted;
                        ShowMandatory = CityIsMandatory;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(CountryRegionCode; Rec."Country/Region Code")
                    {
                        Editable = ContactFieldsEditable;
                        Importance = Additional;
                        ShowMandatory = CountryRegionIsMandatory;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(EMail; Rec."E-Mail")
                    {
                        Editable = ContactFieldsEditable;
                        ShowMandatory = EMailIsMandatory;

                        trigger OnValidate()
                        var
                            EmailAccount: Codeunit "Email Account";
                        begin
                            if not EmailAccount.ValidateEmailAddresses(Rec."E-Mail") then
                                Error(EmailInvalidErr);
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(PhoneNo; Rec."Phone No.")
                    {
                        Editable = ContactFieldsEditable;
                        ShowMandatory = PhoneNoIsMandatory;

                        trigger OnValidate()
                        var
                            TempMatches: Record Matches temporary;
                            Regex: Codeunit Regex;
                            RegexText: Text;
                        begin
                            RegexText := '([0-9\(\)\/\+ \-]*)'; // Valid: all numbers, brackets, spaces and a plus sign 
                            Regex.Match(Rec."Phone No.", RegexText, 0, TempMatches);
                            if not TempMatches.ReadValue().Contains(Rec."Phone No.") then
                                Error(PhoneInvalidErr);
                            CurrPage.SaveRecord();
                        end;
                    }
                }
                usercontrol("BET FN ScanField"; "BET ADD ScanField")
                {
                    trigger OnReady()
                    var
                        CaptionLbl: Label 'Scanfield';
                    begin
                        CurrPage."BET FN ScanField".Caption(CaptionLbl);
                        CurrPage."BET FN ScanField".Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
                        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                        Barcode: Code[20];
                        LastScanColourText: Text[50];
                    begin
                        BETFNItemRequestSetup.Get();
                        if BETFNItemRequestSetup."Open Matrix for Scan" then begin
                            Rec.Canceled := false;
                            OpenMatrix := true;
                        end else
                            OpenMatrix := false;

                        Rec.Modify(true);
                        Barcode := CopyStr(Value, 1, MaxStrLen(Barcode));

                        BETFNItemRequestMgt.SetOpenMatrix(OpenMatrix);
                        BETFNItemRequestMgt.CreateItemRequestFromScanfield(Barcode, Rec, Rec.Canceled);

                        Barcode := CopyStr(Value, 1, MaxStrLen(Barcode));

                        BETFNItemRequestMgt.GetLastScanInformation(Rec, Barcode,
                                                  Rec."Item No.",
#pragma warning disable AA0139
                                                  Rec."Item Description",
#pragma warning restore AA0139,
                                                  Rec.Size,
                                                  Rec."Size Run",
                                                  Rec.Colour,
                                                  LastScanColourText,
                                                  LastEAN,
                                                  QtyScannedLastSKU,
                                                  QtyTotalScanned);

                        Rec.Canceled := false;
                        Rec.Modify();
                        CurrPage.Update(false);
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }

                field("BET FNLastEAN"; LastEAN)
                {
                    ToolTip = 'Specifies the EAN of the scanned item.';
                    Caption = 'Barcode';
                    Editable = false;
                    Importance = Additional;
                }
                field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU)
                {
                    ToolTip = 'Specifies the quantity of the scanned item.';
                    BlankZero = true;
                    Caption = 'Qty. last SKU scanned from User';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    Importance = Additional;
                }
                field("BET FN QtyTotalScanned"; QtyTotalScanned)
                {
                    ToolTip = 'Specifies the total scanned quantity.';
                    BlankZero = true;
                    Caption = 'Total Qty. scanned';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    Importance = Additional;
                }
                //}
            }

            part(ItemRequestLines; "BET FN Item Request Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            systempart(Control73713; Links)
            {
            }
            systempart(Control73712; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Matrix")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Open Matrix';
                Image = ShowMatrix;
                ToolTip = 'Opens the matrix to fill the Lines.';

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.OpenMatrixFromItemRequestHeader(Rec);
                    CurrPage.Update(false);
                end;
            }
            action("Create Transfer Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Create Transfer Orders';
                Ellipsis = true;
                Image = NewTransferOrder;
                ShortcutKey = 'F9';
                ToolTip = 'Create a transfer order for each transfer-from location in the document lines.';

                trigger OnAction()
                begin
                    CreateTransferOrders(Codeunit::"BET FN Item Req Process YesNo");
                end;
            }
            action(Release)
            {
                ApplicationArea = All;
                ToolTip = 'Release the document. This will make the document unavailable for any modification.';
                Caption = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
                begin
                    if ConfirmRelease() then
                        BETFNReleaseItemRequest.PerformManualCheckAndRelease(Rec);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                ToolTip = 'Reopen the document. This will make the document available for modification again.';
                Caption = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                var
                    BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
                begin
                    BETFNReleaseItemRequest.Reopen(Rec);
                    CurrPage.Update(false);
                end;
            }
            action("Archive Document manually")
            {
                ApplicationArea = All;
                Caption = 'Archive Document manually';
                ToolTip = 'Archive the current document manually.';
                Image = Archive;
                Visible = ArchiveIsActive;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ConfirmArchiveEntryQst: Label 'You will archive the document no = %1 \\Do you want to continue?', Comment = '%1: Document no';
                begin
                    if ConfirmManagement.GetResponse(StrSubstNo(ConfirmArchiveEntryQst, Rec."No."), false) then
                        BETFNItemRequestMgt.ArchiveItemRequest(Rec);
                end;
            }
            action("View archiv entries")
            {
                ApplicationArea = All;
                Caption = 'Archiv entries';
                ToolTip = 'view all archiv entries for the current document.';
                Image = ShowList;

                trigger OnAction()
                var
                    BETFNItemRequestArchiv: Record "BET FN Item Request Head Arch";
                begin
                    BETFNItemRequestArchiv.Reset();
                    BETFNItemRequestArchiv.SetRange("No.", Rec."No.");
                    Page.Run(Page::"BET FN Item Request Archives", BETFNItemRequestArchiv);
                end;
            }
            action(RefreshCustomerData)
            {
                ApplicationArea = All;
                ToolTip = 'Execute refresh customer data.';
                Caption = 'Refresh Customer Data';
                Image = Refresh;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.RefreshCustomerData(Rec);
                end;
            }
        }

        area(Navigation)
        {
            action(ContactCard)
            {
                ApplicationArea = All;
                ToolTip = 'View or edit the current contact.';
                Caption = 'Contact';
                Image = CustomerContact;

                RunObject = page "Contact Card";
                RunPageLink = "No." = field("Contact No.");
            }
            action(ContactSearch)
            {
                ApplicationArea = All;
                ToolTip = 'Execute contact search.';
                Caption = 'Contact Search';
                Image = ShipAddress;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    BETFNItemRequestMgt.SearchContact(Rec);
                end;
            }
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;

                action(TransferHeader)
                {
                    ApplicationArea = All;
                    ToolTip = 'View transfer orders.';
                    Caption = 'Transfer Orders';
                    Image = ShowList;
                    Visible = not TabletClientUsed;

                    RunObject = page "Transfer Orders";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("No.");
                }
                action(TransferMobileHeader)
                {
                    ApplicationArea = All;
                    ToolTip = 'View transfer orders.';
                    Caption = 'Transfer Orders';
                    Image = ShowList;
                    Visible = TabletClientUsed;

                    RunObject = page "BET FN Mobile Transfer Orders";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("No.");
                }
                action(PostedTransferShipments)
                {
                    ApplicationArea = All;
                    ToolTip = 'View posted transfer shipments.';
                    Caption = 'Posted Transfer Shipments';
                    Image = ShowList;

                    RunObject = page "Posted Transfer Shipments";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("No.");
                }
                action(PostedTransferReceipts)
                {
                    ApplicationArea = All;
                    ToolTip = 'View posted transfer receipts.';
                    Caption = 'Posted Transfer Receipts';
                    Image = ShowList;

                    RunObject = page "Posted Transfer Receipts";
                    RunPageLink = "BET FN Source Type2" = const("Item Request"),
                                  "BET FN Source No" = field("No.");
                }
            }
            action("Transfer Order Rejections")
            {
                ApplicationArea = All;
                ToolTip = 'Transfer Order Rejections';
                Caption = 'Transfer Order Rejections';
                Image = ShowList;

                trigger OnAction()
                var
                    TransferOrderRejections: Record "BET FN Trans Order Rejection";
                begin
                    TransferOrderRejections.Reset();
                    TransferOrderRejections.SetRange("Source No.", Rec."No.");
                    TransferOrderRejections.SetRange("Source Document Type", TransferOrderRejections."Source Document Type"::"Item Request");
                    Page.Run(Page::"BET FN Trans Order Rejections", TransferOrderRejections);
                end;
            }
        }
        area(Promoted)
        {
            actionref("Create Transfer Orders_Promoted"; "Create Transfer Orders")
            {
            }
            actionref("Open Matrix_Promoted"; "Open Matrix")
            {
            }
            group(StatusGroup)
            {
                Caption = 'Status';
                ShowAs = SplitButton;

                actionref(Release_Promoted; Release)
                {
                }
                actionref(Reopen_Promoted; Reopen)
                {
                }
            }
            group("Transfer Orders")
            {
                Caption = 'Transfer Orders';
                ShowAs = SplitButton;
                actionref(TransferHeader_Promoted; TransferHeader)
                {
                }
                actionref(TransferMobileHeader_Promoted; TransferMobileHeader)
                {
                }
                actionref(PostedTransferShipments_Promoted; PostedTransferShipments)
                {
                }
                actionref(PostedTransferReceipts_Promoted; PostedTransferReceipts)
                {
                }
                actionref("Transfer Order Rejections_Promoted"; "Transfer Order Rejections")
                {
                }
            }
            group(Contact)
            {
                Caption = 'Contact';
                ShowAs = SplitButton;
                actionref(ContactCard_Promoted; ContactCard)
                {
                }
                actionref(ContactSearch_Promoted; ContactSearch)
                {
                }
                actionref(RefreshCustomerData_Promoted; RefreshCustomerData)
                {
                }
            }
            group(Archive)
            {
                Caption = 'Archive';
                ShowAs = SplitButton;
                actionref("View archiv entries_Promoted"; "View archiv entries")
                {
                }
                actionref("Archive Document manually_Promoted"; "Archive Document manually")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CheckArchiveFields();
        ContactFieldsMgt();

        // [tablet client]
        if CurrentClientType() = ClientType::Tablet then
            TabletClientUsed := true
        else
            TabletClientUsed := false;
    end;

    trigger OnAfterGetRecord()
    begin
        ContactFieldsMgt();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetMandatoryForContactFields();
        StatusStyleTxt := Rec.GetStatusStyleText();
    end;

    var
        AddressIsMandatory: Boolean;
        ArchiveIsActive: Boolean;
        CityIsMandatory: Boolean;
        ContactEditable: Boolean;

        //Modify Properties
        ContactFieldsEditable: Boolean;
        CountryRegionIsMandatory: Boolean;
        EMailIsMandatory: Boolean;
        OpenMatrix: Boolean;

        OptionalContactFieldsVisible: Boolean;
        PhoneNoIsMandatory: Boolean;
        PostCodeIsMandatory: Boolean;
        SalespersonIsMandatory: Boolean;
        TabletClientUsed: Boolean;
        LastEAN: Code[20];
        QtyScannedLastSKU: Decimal;
        QtyTotalScanned: Decimal;

        EmailInvalidErr: Label 'Email address is not valid.';
        PhoneInvalidErr: Label 'Phone number is not valid.';
        StatusStyleTxt: Text;

    /// <summary>
    /// Manage the editability of the contact fields.
    /// Uses the current record state to control contact field editability.
    /// </summary>
    local procedure ContactFieldsMgt()
    begin
        if Rec."Is New Contact" and (Rec.Status = Rec.Status::Open) then begin
            ContactFieldsEditable := true;
            ContactEditable := false;

            OptionalContactFieldsVisible := true;
        end else begin
            ContactFieldsEditable := false;
            ContactEditable := true;
            OptionalContactFieldsVisible := false;
        end;

        if Rec.Status <> Rec.Status::Open then begin
            ContactFieldsEditable := false;
            ContactEditable := false;
            OptionalContactFieldsVisible := false;
        end;
    end;

    /// <summary>
    /// Checks if Archive Is Active in the Setup and sets the ArchiveIsActive variable to control the Archive-Actions.
    /// </summary>
    local procedure CheckArchiveFields()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Archive Document" = true then
            ArchiveIsActive := true
        else
            ArchiveIsActive := false;
    end;

    local procedure ConfirmRelease(): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ReleaseQst: Label 'Do you want to release the item request?';
    begin
        if not ConfirmManagement.GetResponse(ReleaseQst, false) then
            exit(false);
        exit(true)
    end;

    local procedure CreateTransferOrders(PostingCodeunitID: Integer): Boolean
    var
        ErrorContextElement: Codeunit "Error Context Element";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageManagement: Codeunit "Error Message Management";
    begin
        ErrorMessageManagement.Activate(ErrorMessageHandler);
        ErrorMessageManagement.PushContext(ErrorContextElement, Rec.RecordId(), 0, '');

        Codeunit.Run(PostingCodeunitID, Rec);
    end;

    local procedure SetMandatoryForContactFields()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Salesperson mandatory" then
            SalespersonIsMandatory := true
        else
            SalespersonIsMandatory := false;
        if BETFNItemRequestSetup."Address mandatory" then
            AddressIsMandatory := true
        else
            AddressIsMandatory := false;
        if BETFNItemRequestSetup."Post-Code mandatory" then
            PostCodeIsMandatory := true
        else
            PostCodeIsMandatory := false;
        if BETFNItemRequestSetup."City mandatory" then
            CityIsMandatory := true
        else
            CityIsMandatory := false;
        if BETFNItemRequestSetup."Country/Region mandatory" then
            CountryRegionIsMandatory := true
        else
            CountryRegionIsMandatory := false;
        if BETFNItemRequestSetup."E-Mail mandatory" then
            EMailIsMandatory := true
        else
            EMailIsMandatory := false;
        if BETFNItemRequestSetup."Phone No. mandatory" then
            PhoneNoIsMandatory := true
        else
            PhoneNoIsMandatory := false;
    end;
}
