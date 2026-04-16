/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232555 "BET FN Data Exchange Procs Sts"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Data Exchange Proc. Status';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN EDI Cue";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37395 Pending - no longer needed';
    ObsoleteTag = '25.5';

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
                            BlankZero = true;
                        }
                        field("EDI IN ORDERS"; Rec."EDI IN ORDERS")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP"; Rec."EDI IN ORDRSP")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN DESADV"; Rec."EDI IN DESADV")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC"; Rec."EDI IN INVOIC")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT"; Rec."EDI IN SLSRPT")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT"; Rec."EDI IN INVRPT")
                        {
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
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP Processed"; Rec."EDI IN ORDRSP Processed")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN DESADV Processed"; Rec."EDI IN DESADV Processed")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC Processed"; Rec."EDI IN INVOIC Processed")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT Processed"; Rec."EDI IN SLSRPT Processed")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT Processed"; Rec."EDI IN INVRPT Processed")
                        {
                            BlankZero = true;
                        }
                    }
                    group("Thereof processed and archived")
                    {
                        Caption = 'Thereof processed and archived';
                        field("EDI IN PRICAT Line Archiv"; Rec."EDI IN PRICAT Line Archiv")
                        {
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
                        }
                        field("EDI IN INVOIC Processed Arch."; Rec."EDI IN INVOIC Processed Arch.")
                        {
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
                            BlankZero = true;
                        }
                        field("EDI IN ORDRSP To Process"; Rec."EDI IN ORDRSP To Process")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN DESADV To Process"; Rec."EDI IN DESADV To Process")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVOIC To Process"; Rec."EDI IN INVOIC To Process")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN SLSRPT To Process"; Rec."EDI IN SLSRPT To Process")
                        {
                            BlankZero = true;
                        }
                        field("EDI IN INVRPT To Process"; Rec."EDI IN INVRPT To Process")
                        {
                            BlankZero = true;
                        }
                    }
                    group(Error)
                    {
                        Caption = 'Error';
                        field("EDI IN PRICAT Error"; Rec."EDI IN PRICAT Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN ORDERS Error"; Rec."EDI IN ORDERS Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN ORDRSP Error"; Rec."EDI IN ORDRSP Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN DESADV Error"; Rec."EDI IN DESADV Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN INVOIC Error"; Rec."EDI IN INVOIC Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN SLSRPT Error"; Rec."EDI IN SLSRPT Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI IN INVRPT Error"; Rec."EDI IN INVRPT Error")
                        {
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
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS"; Rec."EDI OUT ORDERS")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP"; Rec."EDI OUT ORDRSP")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV"; Rec."EDI OUT DESADV")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE"; Rec."EDI OUT INVOICE")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT"; Rec."EDI OUT SLSRPT")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT"; Rec."EDI OUT INVRPT")
                        {
                            BlankZero = true;
                        }
                    }
                    group("Thereof Exported")
                    {
                        Caption = 'Thereof Exported';
                        field("EDI OUT PRICAT Exported"; Rec."EDI OUT PRICAT Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS Exported"; Rec."EDI OUT ORDERS Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP Exported"; Rec."EDI OUT ORDRSP Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV Exported"; Rec."EDI OUT DESADV Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE Exported"; Rec."EDI OUT INVOICE Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT Exported"; Rec."EDI OUT SLSRPT Exported")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT Exported"; Rec."EDI OUT INVRPT Exported")
                        {
                            BlankZero = true;
                        }
                    }
                    group("Thereof to Exported")
                    {
                        Caption = 'Thereof to Exported';
                        field("EDI OUT PRICAT To Export"; Rec."EDI OUT PRICAT To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT ORDERS To Export"; Rec."EDI OUT ORDERS To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT ORDRSP To Export"; Rec."EDI OUT ORDRSP To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT DESADV To Export"; Rec."EDI OUT DESADV To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVOICE To Export"; Rec."EDI OUT INVOICE To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT SLSRPT To Export"; Rec."EDI OUT SLSRPT To Export")
                        {
                            BlankZero = true;
                        }
                        field("EDI OUT INVRPT To Export"; Rec."EDI OUT INVRPT To Export")
                        {
                            BlankZero = true;
                        }
                    }
                    group(Control1905136801)
                    {
                        Caption = 'Error';
                        field("EDI OUT PRICAT Error"; Rec."EDI OUT PRICAT Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT ORDERS Error"; Rec."EDI OUT ORDERS Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT ORDRSP Error"; Rec."EDI OUT ORDRSP Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT DESADV Error"; Rec."EDI OUT DESADV Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT INVOICE Error"; Rec."EDI OUT INVOICE Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT SLSRPT Error"; Rec."EDI OUT SLSRPT Error")
                        {
                            BlankZero = true;
                            Style = Attention;
                            StyleExpr = true;
                        }
                        field("EDI OUT INVRPT Error"; Rec."EDI OUT INVRPT Error")
                        {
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
                        Caption = 'Unposted POS Lines';
                        ObsoleteState = Pending;
                        ObsoleteReason = 'not used anymore (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';
                    }
                    field("Item Journal Template Filter"; Rec."Item Journal Template Filter")
                    {
                        Caption = 'Journal Template Filter';
                    }
                    field("Journal Batch Filter"; Rec."Journal Batch Filter")
                    {
                        Caption = 'Journal Name Filter';
                        ObsoleteState = Pending;
                        ObsoleteReason = 'not used anymore (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';
                        Visible = false;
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