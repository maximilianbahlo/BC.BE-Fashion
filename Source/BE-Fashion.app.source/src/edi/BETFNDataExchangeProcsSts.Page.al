/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232555 "BET FN Data Exchange Procs Sts"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Data Exchange Proc. Status';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN EDI Cue";

    layout
    {
        area(content)
        {
            group("In")
            {
                Caption = 'In';
                fixed(Control1903271801)
                {
                    ShowCaption = false;
                    group(Number)
                    {
                        Caption = 'Number';
                        field("EDI IN PRICAT"; "EDI IN PRICAT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN PRICAT.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDERS"; "EDI IN ORDERS")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN ORDERS.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP"; "EDI IN ORDRSP")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN ORDRSP.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV"; "EDI IN DESADV")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN DESADV.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC"; "EDI IN INVOIC")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN INVOIC.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT"; "EDI IN SLSRPT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN SLSRPT.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT"; "EDI IN INVRPT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN INVRPT.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof Processed")
                    {
                        Caption = 'Thereof Processed';
                        field(Text000_G; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of the processed documents.';
                            Visible = false;
                        }
                        field("EDI IN ORDERS Processed"; "EDI IN ORDERS Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of IN ORDERS Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP Processed"; "EDI IN ORDRSP Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN ORDRSP Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV Processed"; "EDI IN DESADV Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN DESADV Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC Processed"; "EDI IN INVOIC Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN INVOIC Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT Processed"; "EDI IN SLSRPT Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN SLSRPT Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT Processed"; "EDI IN INVRPT Processed")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN INVRPT Processed.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof processed and archived")
                    {
                        Caption = 'Thereof processed and archived';
                        field("EDI IN PRICAT Line Archiv"; "EDI IN PRICAT Line Archiv")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the EDI IN PRICAT Line Archiv.';
                        }
                        field(Control1119402090; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies.';
                            Visible = false;
                        }
                        field(Control1119402091; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies.';
                            Visible = false;
                        }
                        field("EDI IN DESADV Processed Arch."; "EDI IN DESADV Processed Arch.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of archived processed IN DESADV';
                        }
                        field("EDI IN INVOIC Processed Arch."; "EDI IN INVOIC Processed Arch.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of archived processed IN INVOIC.';
                        }
                        field(Control1119402092; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies.';
                            Visible = false;
                        }
                        field(Control1119402093; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies.';
                            Visible = false;
                        }
                    }
                    group("Thereof to Process")
                    {
                        Caption = 'Thereof to Process';
                        field(Control1119402094; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of elements to process.';
                            Caption = 'Thereof to Process';
                            Visible = false;
                        }
                        field("EDI IN ORDERS To Process"; "EDI IN ORDERS To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN ORDERS To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP To Process"; "EDI IN ORDRSP To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN ORDRSP To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV To Process"; "EDI IN DESADV To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies No. of EDI IN DESADV To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC To Process"; "EDI IN INVOIC To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies No. of EDI IN INVOIC To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT To Process"; "EDI IN SLSRPT To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies No. of EDI IN SLSRPT To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT To Process"; "EDI IN INVRPT To Process")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies No. of EDI IN INVRPT To Process.';
                            BlankZero = true;
                        }
                    }
                    group(Error)
                    {
                        Caption = 'Error';
                        field("EDI IN PRICAT Error"; "EDI IN PRICAT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN PRICAT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN ORDERS Error"; "EDI IN ORDERS Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN ORDERS with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN ORDRSP Error"; "EDI IN ORDRSP Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN ORDRSP with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN DESADV Error"; "EDI IN DESADV Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN DESADV with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN INVOIC Error"; "EDI IN INVOIC Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN INVOIC with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN SLSRPT Error"; "EDI IN SLSRPT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN SLSRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI IN INVRPT Error"; "EDI IN INVRPT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI IN INVRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                    }
                }
            }
            group(Out)
            {
                Caption = 'Out';
                fixed(Control1904487801)
                {
                    ShowCaption = false;
                    group(Control1907940001)
                    {
                        Caption = 'Number';
                        field("EDI OUT PRICAT"; "EDI OUT PRICAT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT PRICAT.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS"; "EDI OUT ORDERS")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDERS.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP"; "EDI OUT ORDRSP")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDRSP.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV"; "EDI OUT DESADV")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT DESADV.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE"; "EDI OUT INVOICE")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVOICE.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT"; "EDI OUT SLSRPT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT SLSRPT.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT"; "EDI OUT INVRPT")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVRPT.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof Exported")
                    {
                        Caption = 'Thereof Exported';
                        field("EDI OUT PRICAT Exported"; "EDI OUT PRICAT Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT PRICAT Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS Exported"; "EDI OUT ORDERS Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDERS Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP Exported"; "EDI OUT ORDRSP Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDRSP Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV Exported"; "EDI OUT DESADV Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT DESADV Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE Exported"; "EDI OUT INVOICE Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVOICE Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT Exported"; "EDI OUT SLSRPT Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT SLSRPT Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT Exported"; "EDI OUT INVRPT Exported")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVRPT Exported.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof to Exported")
                    {
                        Caption = 'Thereof to Exported';
                        field("EDI OUT PRICAT To Export"; "EDI OUT PRICAT To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT PRICAT To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS To Export"; "EDI OUT ORDERS To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDERS To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP To Export"; "EDI OUT ORDRSP To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDRSP To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV To Export"; "EDI OUT DESADV To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT DESADV To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE To Export"; "EDI OUT INVOICE To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVOICE To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT To Export"; "EDI OUT SLSRPT To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT SLSRPT To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT To Export"; "EDI OUT INVRPT To Export")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVRPT To Export.';
                            BlankZero = true;
                        }
                    }
                    group(Control1905136801)
                    {
                        Caption = 'Error';
                        field("EDI OUT PRICAT Error"; "EDI OUT PRICAT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT PRICAT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT ORDERS Error"; "EDI OUT ORDERS Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDERS with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT ORDRSP Error"; "EDI OUT ORDRSP Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT ORDRSP with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT DESADV Error"; "EDI OUT DESADV Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT DESADV with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT INVOICE Error"; "EDI OUT INVOICE Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVOICE with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT SLSRPT Error"; "EDI OUT SLSRPT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT SLSRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                        field("EDI OUT INVRPT Error"; "EDI OUT INVRPT Error")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the number of EDI OUT INVRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = TRUE;
                        }
                    }
                }
            }
            group(POS)
            {
                Caption = 'POS';
                group("POS Turnover")
                {
                    Caption = 'POS Turnover';
                    field("POS New Journal Lines"; "POS New Journal Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies Unposted POS Lines.';
                        Caption = 'Unposted POS Lines';
                    }
                    field("Item Journal Template Filter"; "Item Journal Template Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Journal Template Filter.';
                        Caption = 'Journal Template Filter';
                    }
                    field("Journal Batch Filter"; "Journal Batch Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Journal Name Filter.';
                        Caption = 'Journal Name Filter';
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if WindowOpen_G then begin
            Window_G.Close();
            WindowOpen_G := false;
        end;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        if true then begin
            Window_G.Open(IdentifyStatusLbl);
            WindowOpen_G := true;
        end;

        Find('-');
        if WindowOpen_G then begin
            Window_G.Close();
            WindowOpen_G := false;
        end;
        exit(true);
    end;

    trigger OnInit()
    begin
        Window_G.Open(IdentifyStatusLbl);
        WindowOpen_G := true;
    end;

    trigger OnOpenPage()
    begin
        if not Get() then
            Insert();
    end;

    var
        Window_G: Dialog;
        WindowOpen_G: Boolean;
        IdentifyStatusLbl: Label 'Identify status, please wait.';
        PlaceholderLbl: Label 'Placeholder';
}

