/// <summary>
/// [general-transfer]
/// Modules: 
/// </summary>
report 5079234 "BET FN Copy Document Transfer"
{
    // beterna CLI 30.07.19 Code-Isolierung: Funktionsaufruf in Fkt. "OnPreReport" angepasst

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Copy Document Transfer';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(DocType; DocType_G)
                {
                    ApplicationArea = All;
                    Caption = 'Document Type';
                    OptionCaption = 'Transfer Order,Posted Transfer Shpt.';
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; DocNo)
                {
                    ApplicationArea = All;
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the Document No.';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupDocNo();
                        ValidateDocNo();
                    end;

                    trigger OnValidate()
                    begin
                        ValidateDocNo();
                    end;
                }
                group("From Location")
                {
                    Caption = 'From Location';
                    Editable = false;
                    field(TransferFromCode; TransferFromCode_G)
                    {
                        ApplicationArea = All;
                        ShowCaption = false;
                    }
                    field(TransferFromName; TransferFromName_G)
                    {
                        ApplicationArea = All;
                        ShowCaption = false;
                    }
                }
                group("To Location")
                {
                    Caption = 'To Location';
                    Editable = false;
                    field(TransferToCode; TransferToCode_G)
                    {
                        ApplicationArea = All;
                        ShowCaption = false;
                    }
                    field(TransferToName; TransferToName_G)
                    {
                        ApplicationArea = All;
                        ShowCaption = false;
                    }
                }
                field("Include Header"; IncludeHeader)
                {
                    ApplicationArea = All;
                    Caption = 'Incl. Header';
                    ToolTip = 'Specifies whether to include Header.';
                }
                field(LinesWithQuantity; LinesWithQuantity_G)
                {
                    ApplicationArea = All;
                    Caption = 'Lines with Quantities';
                    ToolTip = 'Specifies Lines with Quantities.';
                }
            }
        }
    }

    trigger OnPreReport()
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        CopyDocMgt.SetProperties(IncludeHeader, false, false, false, false, false, false);
        // beterna CLI 30.07.19...
        // CopyDocMgt.CopyTransferDocument_FN(DocNo,DocType_G,TransferHeader_GT,LinesWithQuantity_G);
        CopyDocumentMgtFunctions_LC.CopyTransferDocument_FN(DocNo, DocType_G, TransferHeader_GT, LinesWithQuantity_G);
        // ...beterna CLI 30.07.19
    end;

    var
        TransferShptHeader_GT: Record "Transfer Shipment Header";
        TransferRcptHeader_GT: Record "Transfer Receipt Header";
        TransferHeader_GT: Record "Transfer Header";
        FromTransferHeader: Record "Transfer Header";
        FromTransferShptHeader_GT: Record "Transfer Shipment Header";
        FromTransferRcptHeader_GT: Record "Transfer Receipt Header";
        CopyDocMgt: Codeunit "Copy Document Mgt.";
        DocNo: Code[20];
        IncludeHeader: Boolean;
        LinesWithQuantity_G: Boolean;
        DocType_G: Option "Transfer Order","Posted Transfer Shpt.","Posted Transfer Rcpt.";
        TransferFromCode_G: Code[10];
        TransferToCode_G: Code[10];
        TransferFromName_G: Text[50];
        TransferToName_G: Text[50];

    procedure SetTransferHeader(var NewTransferHeader_PT: Record "Transfer Header")
    begin
        NewTransferHeader_PT.TestField("No.");
        TransferHeader_GT := NewTransferHeader_PT;
    end;

    local procedure ValidateDocNo()
    begin

        if DocNo = '' then begin
            case DocType_G of
                DocType_G::"Transfer Order":
                    FromTransferHeader.Init();
                DocType_G::"Posted Transfer Shpt.":
                    FromTransferShptHeader_GT.Init();
                DocType_G::"Posted Transfer Rcpt.":
                    FromTransferRcptHeader_GT.Init();
            end;
        end else begin
            case DocType_G of
                DocType_G::"Transfer Order":
                    begin
                        if DocNo <> FromTransferHeader."No." then begin
                            FromTransferHeader.Init();
                            FromTransferHeader.Get(DocNo);
                        end;
                        FromTransferHeader."No." := '';
                    end;

                DocType_G::"Posted Transfer Shpt.":
                    begin
                        if DocNo <> FromTransferShptHeader_GT."No." then begin
                            FromTransferShptHeader_GT.Init();
                            FromTransferShptHeader_GT.Get(DocNo);
                        end;
                        FromTransferShptHeader_GT."No." := '';
                    end;

                DocType_G::"Posted Transfer Rcpt.":
                    begin
                        if DocNo <> FromTransferRcptHeader_GT."No." then begin
                            FromTransferRcptHeader_GT.Init();
                            FromTransferRcptHeader_GT.Get(DocNo);
                        end;
                        FromTransferRcptHeader_GT."No." := '';
                    end;
            end;
        end;

        if DocNo <> '' then begin
            case DocType_G of
                DocType_G::"Transfer Order":
                    begin
                        FromTransferHeader.Get(DocNo);
                        TransferFromCode_G := FromTransferHeader."Transfer-from Code";
                        TransferFromName_G := FromTransferHeader."Transfer-from Name";
                        TransferToCode_G := FromTransferHeader."Transfer-to Code";
                        TransferToName_G := FromTransferHeader."Transfer-to Name";
                    end;
                DocType_G::"Posted Transfer Shpt.":
                    begin
                        FromTransferShptHeader_GT.Get(DocNo);
                        TransferFromCode_G := FromTransferShptHeader_GT."Transfer-from Code";
                        TransferFromName_G := FromTransferShptHeader_GT."Transfer-from Name";
                        TransferToCode_G := FromTransferShptHeader_GT."Transfer-to Code";
                        TransferToName_G := FromTransferShptHeader_GT."Transfer-to Name";
                    end;

                DocType_G::"Posted Transfer Rcpt.":
                    begin
                        FromTransferRcptHeader_GT.Get(DocNo);
                        TransferFromCode_G := FromTransferRcptHeader_GT."Transfer-from Code";
                        TransferFromName_G := FromTransferRcptHeader_GT."Transfer-from Name";
                        TransferToCode_G := FromTransferRcptHeader_GT."Transfer-to Code";
                        TransferToName_G := FromTransferRcptHeader_GT."Transfer-to Name";
                    end;

            end
        end else begin

            TransferFromCode_G := '';
            TransferFromName_G := '';
            TransferToCode_G := '';
            TransferToName_G := '';

        end;
    end;

    local procedure LookupDocNo()
    begin
        case DocType_G of
            DocType_G::"Transfer Order":
                begin
                    if Page.RunModal(0, FromTransferHeader) = Action::LookupOK then
                        DocNo := FromTransferHeader."No.";
                end;

            DocType_G::"Posted Transfer Shpt.":
                begin
                    if Page.RunModal(0, TransferShptHeader_GT) = Action::LookupOK then
                        DocNo := TransferShptHeader_GT."No.";
                end;

            DocType_G::"Posted Transfer Rcpt.":
                begin
                    if Page.RunModal(0, TransferRcptHeader_GT) = Action::LookupOK then
                        DocNo := TransferRcptHeader_GT."No.";
                end;
        end;
    end;

    local procedure PageLookupDocNo()
    begin
        ValidateDocNo();
    end;
}

