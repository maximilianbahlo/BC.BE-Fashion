/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232555 "BET FN Data Exchange Procs Sts"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Data Exchange Proc. Status';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN EDI Cue";

    layout
    {
        area(Content)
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
                        field("EDI IN PRICAT"; Rec."EDI IN PRICAT")
                        {
                            ToolTip = 'Specifies the number of IN PRICAT.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDERS"; Rec."EDI IN ORDERS")
                        {
                            ToolTip = 'Specifies the number of IN ORDERS.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP"; Rec."EDI IN ORDRSP")
                        {
                            ToolTip = 'Specifies the number of IN ORDRSP.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV"; Rec."EDI IN DESADV")
                        {
                            ToolTip = 'Specifies the number of IN DESADV.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC"; Rec."EDI IN INVOIC")
                        {
                            ToolTip = 'Specifies the number of IN INVOIC.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT"; Rec."EDI IN SLSRPT")
                        {
                            ToolTip = 'Specifies the number of IN SLSRPT.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT"; Rec."EDI IN INVRPT")
                        {
                            ToolTip = 'Specifies the number of IN INVRPT.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof Processed")
                    {
                        Caption = 'Thereof Processed';
                        field(Text000_G; PlaceholderLbl)
                        {
                            Caption = 'No. of processed documents';
                            ToolTip = 'Specifies the number of the processed documents.';
                            Visible = false;
                        }
                        field("EDI IN ORDERS Processed"; Rec."EDI IN ORDERS Processed")
                        {
                            ToolTip = 'Specifies the number of IN ORDERS Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP Processed"; Rec."EDI IN ORDRSP Processed")
                        {
                            ToolTip = 'Specifies the EDI IN ORDRSP Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV Processed"; Rec."EDI IN DESADV Processed")
                        {
                            ToolTip = 'Specifies the EDI IN DESADV Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC Processed"; Rec."EDI IN INVOIC Processed")
                        {
                            ToolTip = 'Specifies the EDI IN INVOIC Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT Processed"; Rec."EDI IN SLSRPT Processed")
                        {
                            ToolTip = 'Specifies the EDI IN SLSRPT Processed.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT Processed"; Rec."EDI IN INVRPT Processed")
                        {
                            ToolTip = 'Specifies the EDI IN INVRPT Processed.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof processed and archived")
                    {
                        Caption = 'Thereof processed and archived';
                        field("EDI IN PRICAT Line Archiv"; Rec."EDI IN PRICAT Line Archiv")
                        {
                            ToolTip = 'Specifies the EDI IN PRICAT Line Archiv.';
                        }
                        field(Control1119402090; PlaceholderLbl)
                        {
                            ToolTip = 'Specifies.';
                            Visible = false;
                            Caption = 'Placeholder';
                        }
                        field(Control1119402091; PlaceholderLbl)
                        {
                            ToolTip = 'Specifies.';
                            Visible = false;
                            Caption = 'Placeholder';
                        }
                        field("EDI IN DESADV Processed Arch."; Rec."EDI IN DESADV Processed Arch.")
                        {
                            ToolTip = 'Specifies the number of archived processed IN DESADV';
                        }
                        field("EDI IN INVOIC Processed Arch."; Rec."EDI IN INVOIC Processed Arch.")
                        {
                            ToolTip = 'Specifies the number of archived processed IN INVOIC.';
                        }
                        field(Control1119402092; PlaceholderLbl)
                        {
                            ToolTip = 'Specifies.';
                            Visible = false;
                            Caption = 'Placeholder';
                        }
                        field(Control1119402093; PlaceholderLbl)
                        {
                            ToolTip = 'Specifies.';
                            Visible = false;
                            Caption = 'Placeholder';
                        }
                    }
                    group("Thereof to Process")
                    {
                        Caption = 'Thereof to Process';
                        field(Control1119402094; PlaceholderLbl)
                        {
                            ToolTip = 'Specifies the number of elements to process.';
                            Caption = 'Thereof to Process';
                            Visible = false;
                        }
                        field("EDI IN ORDERS To Process"; Rec."EDI IN ORDERS To Process")
                        {
                            ToolTip = 'Specifies the number of EDI IN ORDERS To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP To Process"; Rec."EDI IN ORDRSP To Process")
                        {
                            ToolTip = 'Specifies the number of EDI IN ORDRSP To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN DESADV To Process"; Rec."EDI IN DESADV To Process")
                        {
                            ToolTip = 'Specifies No. of EDI IN DESADV To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC To Process"; Rec."EDI IN INVOIC To Process")
                        {
                            ToolTip = 'Specifies No. of EDI IN INVOIC To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT To Process"; Rec."EDI IN SLSRPT To Process")
                        {
                            ToolTip = 'Specifies No. of EDI IN SLSRPT To Process.';
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT To Process"; Rec."EDI IN INVRPT To Process")
                        {
                            ToolTip = 'Specifies No. of EDI IN INVRPT To Process.';
                            BlankZero = true;
                        }
                    }
                    group(Error)
                    {
                        Caption = 'Error';
                        field("EDI IN PRICAT Error"; Rec."EDI IN PRICAT Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN PRICAT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN ORDERS Error"; Rec."EDI IN ORDERS Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN ORDERS with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN ORDRSP Error"; Rec."EDI IN ORDRSP Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN ORDRSP with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN DESADV Error"; Rec."EDI IN DESADV Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN DESADV with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN INVOIC Error"; Rec."EDI IN INVOIC Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN INVOIC with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN SLSRPT Error"; Rec."EDI IN SLSRPT Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN SLSRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN INVRPT Error"; Rec."EDI IN INVRPT Error")
                        {
                            ToolTip = 'Specifies the number of EDI IN INVRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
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
                        field("EDI OUT PRICAT"; Rec."EDI OUT PRICAT")
                        {
                            ToolTip = 'Specifies the number of EDI OUT PRICAT.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS"; Rec."EDI OUT ORDERS")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDERS.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP"; Rec."EDI OUT ORDRSP")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDRSP.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV"; Rec."EDI OUT DESADV")
                        {
                            ToolTip = 'Specifies the number of EDI OUT DESADV.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE"; Rec."EDI OUT INVOICE")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVOICE.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT"; Rec."EDI OUT SLSRPT")
                        {
                            ToolTip = 'Specifies the number of EDI OUT SLSRPT.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT"; Rec."EDI OUT INVRPT")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVRPT.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof Exported")
                    {
                        Caption = 'Thereof Exported';
                        field("EDI OUT PRICAT Exported"; Rec."EDI OUT PRICAT Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT PRICAT Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS Exported"; Rec."EDI OUT ORDERS Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDERS Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP Exported"; Rec."EDI OUT ORDRSP Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDRSP Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV Exported"; Rec."EDI OUT DESADV Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT DESADV Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE Exported"; Rec."EDI OUT INVOICE Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVOICE Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT Exported"; Rec."EDI OUT SLSRPT Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT SLSRPT Exported.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT Exported"; Rec."EDI OUT INVRPT Exported")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVRPT Exported.';
                            BlankZero = true;
                        }
                    }
                    group("Thereof to Exported")
                    {
                        Caption = 'Thereof to Exported';
                        field("EDI OUT PRICAT To Export"; Rec."EDI OUT PRICAT To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT PRICAT To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS To Export"; Rec."EDI OUT ORDERS To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDERS To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP To Export"; Rec."EDI OUT ORDRSP To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDRSP To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV To Export"; Rec."EDI OUT DESADV To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT DESADV To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE To Export"; Rec."EDI OUT INVOICE To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVOICE To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT To Export"; Rec."EDI OUT SLSRPT To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT SLSRPT To Export.';
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT To Export"; Rec."EDI OUT INVRPT To Export")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVRPT To Export.';
                            BlankZero = true;
                        }
                    }
                    group(Control1905136801)
                    {
                        Caption = 'Error';
                        field("EDI OUT PRICAT Error"; Rec."EDI OUT PRICAT Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT PRICAT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT ORDERS Error"; Rec."EDI OUT ORDERS Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDERS with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT ORDRSP Error"; Rec."EDI OUT ORDRSP Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT ORDRSP with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT DESADV Error"; Rec."EDI OUT DESADV Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT DESADV with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT INVOICE Error"; Rec."EDI OUT INVOICE Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVOICE with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT SLSRPT Error"; Rec."EDI OUT SLSRPT Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT SLSRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT INVRPT Error"; Rec."EDI OUT INVRPT Error")
                        {
                            ToolTip = 'Specifies the number of EDI OUT INVRPT with Error.';
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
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
                    field("POS New Journal Lines"; Rec."POS New Journal Lines")
                    {
                        ToolTip = 'Specifies Unposted POS Lines.';
                        Caption = 'Unposted POS Lines';
                    }
                    field("Item Journal Template Filter"; Rec."Item Journal Template Filter")
                    {
                        ToolTip = 'Specifies the Item Journal Template Filter.';
                        Caption = 'Journal Template Filter';
                    }
                    field("Journal Batch Filter"; Rec."Journal Batch Filter")
                    {
                        ToolTip = 'Specifies the Journal Name Filter.';
                        Caption = 'Journal Name Filter';
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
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

        Rec.Find('-');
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
        if not Rec.Get() then
            Rec.Insert();
    end;

    var
        WindowOpen_G: Boolean;
        Window_G: Dialog;
        IdentifyStatusLbl: Label 'Identify status, please wait.';
        PlaceholderLbl: Label 'Placeholder';
}