/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5407796 "BET FN Admeas Prod Rcdg Ln"
{
    // beterna FD 25.07.17  - FieldEmphasis

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Admeas Prod Rcdg Ln";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ToolTip = 'Specifies the Admeasurement Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ToolTip = 'Specifies the Tolerance.';
                    Editable = false;
                }
                field("Reference 1"; Rec."Reference 1")
                {
                    ToolTip = 'Specifies the Reference 1.';
                    CaptionClass = GetCaptionClassValue(1, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 1"; Rec."Size 1")
                {
                    ToolTip = 'Specifies the Size 1.';
                    CaptionClass = GetCaptionClassValue(1, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 1"; Rec."Difference 1")
                {
                    ToolTip = 'Specifies the Difference 1.';
                    CaptionClass = GetCaptionClassValue(1, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize01Style;
                }
                field("Reference 2"; Rec."Reference 2")
                {
                    ToolTip = 'Specifies the Reference 2.';
                    CaptionClass = GetCaptionClassValue(2, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 2"; Rec."Size 2")
                {
                    ToolTip = 'Specifies the Size 2.';
                    CaptionClass = GetCaptionClassValue(2, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 2"; Rec."Difference 2")
                {
                    ToolTip = 'Specifies the Difference 2.';
                    CaptionClass = GetCaptionClassValue(2, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize02Style;
                }
                field("Reference 3"; Rec."Reference 3")
                {
                    ToolTip = 'Specifies the Reference 3.';
                    CaptionClass = GetCaptionClassValue(3, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 3"; Rec."Size 3")
                {
                    ToolTip = 'Specifies the Size 3.';
                    CaptionClass = GetCaptionClassValue(3, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 3"; Rec."Difference 3")
                {
                    ToolTip = 'Specifies the Difference 3.';
                    CaptionClass = GetCaptionClassValue(3, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize03Style;
                }
                field("Reference 4"; Rec."Reference 4")
                {
                    ToolTip = 'Specifies the Reference 4.';
                    CaptionClass = GetCaptionClassValue(4, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 4"; Rec."Size 4")
                {
                    ToolTip = 'Specifies the Size 4.';
                    CaptionClass = GetCaptionClassValue(4, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 4"; Rec."Difference 4")
                {
                    ToolTip = 'Specifies the Difference 4.';
                    CaptionClass = GetCaptionClassValue(4, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize04Style;
                }
                field("Reference 5"; Rec."Reference 5")
                {
                    ToolTip = 'Specifies the Reference 5.';
                    CaptionClass = GetCaptionClassValue(5, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 5"; Rec."Size 5")
                {
                    ToolTip = 'Specifies the Size 5.';
                    CaptionClass = GetCaptionClassValue(5, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 5"; Rec."Difference 5")
                {
                    ToolTip = 'Specifies the Difference 5.';
                    CaptionClass = GetCaptionClassValue(5, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize05Style;
                }
                field("Reference 6"; Rec."Reference 6")
                {
                    ToolTip = 'Specifies the Reference 6.';
                    CaptionClass = GetCaptionClassValue(6, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 6"; Rec."Size 6")
                {
                    ToolTip = 'Specifies the Size 6.';
                    CaptionClass = GetCaptionClassValue(6, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 6"; Rec."Difference 6")
                {
                    ToolTip = 'Specifies the Difference 6.';
                    CaptionClass = GetCaptionClassValue(6, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize06Style;
                }
                field("Reference 7"; Rec."Reference 7")
                {
                    ToolTip = 'Specifies the Reference 7.';
                    CaptionClass = GetCaptionClassValue(7, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 7"; Rec."Size 7")
                {
                    ToolTip = 'Specifies the Size 7.';
                    CaptionClass = GetCaptionClassValue(7, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 7"; Rec."Difference 7")
                {
                    ToolTip = 'Specifies the Difference 7.';
                    CaptionClass = GetCaptionClassValue(7, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize07Style;
                }
                field("Reference 8"; Rec."Reference 8")
                {
                    ToolTip = 'Specifies the Reference 8.';
                    CaptionClass = GetCaptionClassValue(8, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 8"; Rec."Size 8")
                {
                    ToolTip = 'Specifies the Size 8.';
                    CaptionClass = GetCaptionClassValue(8, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 8"; Rec."Difference 8")
                {
                    ToolTip = 'Specifies the Difference 8.';
                    CaptionClass = GetCaptionClassValue(8, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize08Style;
                }
                field("Reference 9"; Rec."Reference 9")
                {
                    ToolTip = 'Specifies the Reference 9.';
                    CaptionClass = GetCaptionClassValue(9, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 9"; Rec."Size 9")
                {
                    ToolTip = 'Specifies the Size 9.';
                    CaptionClass = GetCaptionClassValue(9, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 9"; Rec."Difference 9")
                {
                    ToolTip = 'Specifies the Difference 9.';
                    CaptionClass = GetCaptionClassValue(9, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize09Style;
                }
                field("Reference 10"; Rec."Reference 10")
                {
                    ToolTip = 'Specifies the Reference 10.';
                    CaptionClass = GetCaptionClassValue(10, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 10"; Rec."Size 10")
                {
                    ToolTip = 'Specifies the Size 10.';
                    CaptionClass = GetCaptionClassValue(10, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 10"; Rec."Difference 10")
                {
                    ToolTip = 'Specifies the Difference 10.';
                    CaptionClass = GetCaptionClassValue(10, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize10Style;
                }
                field("Reference 11"; Rec."Reference 11")
                {
                    ToolTip = 'Specifies the Reference 11.';
                    CaptionClass = GetCaptionClassValue(11, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 11"; Rec."Size 11")
                {
                    ToolTip = 'Specifies the Size 11.';
                    CaptionClass = GetCaptionClassValue(11, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 11"; Rec."Difference 11")
                {
                    ToolTip = 'Specifies the Difference 11.';
                    CaptionClass = GetCaptionClassValue(11, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize11Style;
                }
                field("Reference 12"; Rec."Reference 12")
                {
                    ToolTip = 'Specifies the Reference 12.';
                    CaptionClass = GetCaptionClassValue(12, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 12"; Rec."Size 12")
                {
                    ToolTip = 'Specifies the Size 12.';
                    CaptionClass = GetCaptionClassValue(12, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 12"; Rec."Difference 12")
                {
                    ToolTip = 'Specifies the Difference 12.';
                    CaptionClass = GetCaptionClassValue(12, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize12Style;
                }
                field("Reference 13"; Rec."Reference 13")
                {
                    ToolTip = 'Specifies the Reference 13.';
                    CaptionClass = GetCaptionClassValue(13, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 13"; Rec."Size 13")
                {
                    ToolTip = 'Specifies the Size 13.';
                    CaptionClass = GetCaptionClassValue(13, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 13"; Rec."Difference 13")
                {
                    ToolTip = 'Specifies the Difference 13.';
                    CaptionClass = GetCaptionClassValue(13, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize13Style;
                }
                field("Reference 14"; Rec."Reference 14")
                {
                    ToolTip = 'Specifies the Reference 14.';
                    CaptionClass = GetCaptionClassValue(14, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 14"; Rec."Size 14")
                {
                    ToolTip = 'Specifies the Size 14.';
                    CaptionClass = GetCaptionClassValue(14, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 14"; Rec."Difference 14")
                {
                    ToolTip = 'Specifies the Difference 14.';
                    CaptionClass = GetCaptionClassValue(14, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize14Style;
                }
                field("Reference 15"; Rec."Reference 15")
                {
                    ToolTip = 'Specifies the Reference 15.';
                    CaptionClass = GetCaptionClassValue(15, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 15"; Rec."Size 15")
                {
                    ToolTip = 'Specifies the Size 15.';
                    CaptionClass = GetCaptionClassValue(15, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 15"; Rec."Difference 15")
                {
                    ToolTip = 'Specifies the Difference 15.';
                    CaptionClass = GetCaptionClassValue(15, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize15Style;
                }
                field("Reference 16"; Rec."Reference 16")
                {
                    ToolTip = 'Specifies the Reference 16.';
                    CaptionClass = GetCaptionClassValue(16, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 16"; Rec."Size 16")
                {
                    ToolTip = 'Specifies the Size 16.';
                    CaptionClass = GetCaptionClassValue(16, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 16"; Rec."Difference 16")
                {
                    ToolTip = 'Specifies the Difference 16.';
                    CaptionClass = GetCaptionClassValue(16, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize16Style;
                }
                field("Reference 17"; Rec."Reference 17")
                {
                    ToolTip = 'Specifies the Reference 17.';
                    CaptionClass = GetCaptionClassValue(17, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 17"; Rec."Size 17")
                {
                    ToolTip = 'Specifies the Size 17.';
                    CaptionClass = GetCaptionClassValue(17, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 17"; Rec."Difference 17")
                {
                    ToolTip = 'Specifies the Difference 17.';
                    CaptionClass = GetCaptionClassValue(17, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize17Style;
                }
                field("Reference 18"; Rec."Reference 18")
                {
                    ToolTip = 'Specifies the Reference 18.';
                    CaptionClass = GetCaptionClassValue(18, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 18"; Rec."Size 18")
                {
                    ToolTip = 'Specifies the Size 18.';
                    CaptionClass = GetCaptionClassValue(18, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 18"; Rec."Difference 18")
                {
                    ToolTip = 'Specifies the Difference 18.';
                    CaptionClass = GetCaptionClassValue(18, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize18Style;
                }
                field("Reference 19"; Rec."Reference 19")
                {
                    ToolTip = 'Specifies the Reference 19.';
                    CaptionClass = GetCaptionClassValue(19, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 19"; Rec."Size 19")
                {
                    ToolTip = 'Specifies the Size 19.';
                    CaptionClass = GetCaptionClassValue(19, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 19"; Rec."Difference 19")
                {
                    ToolTip = 'Specifies the Difference 19.';
                    CaptionClass = GetCaptionClassValue(19, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize19Style;
                }
                field("Reference 20"; Rec."Reference 20")
                {
                    ToolTip = 'Specifies the Reference 20.';
                    CaptionClass = GetCaptionClassValue(20, RefTxt);
                    Editable = false;
                    Visible = ShowRefTxt;
                }
                field("Size 20"; Rec."Size 20")
                {
                    ToolTip = 'Specifies the Size 20.';
                    CaptionClass = GetCaptionClassValue(20, '');

                    trigger OnValidate()
                    begin
                        CurrPage.Update();  // beterna FD 25.07.17
                    end;
                }
                field("Difference 20"; Rec."Difference 20")
                {
                    ToolTip = 'Specifies the Difference 20.';
                    CaptionClass = GetCaptionClassValue(20, DiffTxt);
                    Editable = false;
                    StyleExpr = DiffSize20Style;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowSize(Rec);
        FieldEmphasis(Rec);  // beterna FD 25.07.17
    end;

    trigger OnOpenPage()
    begin
        ShowSize(Rec);
    end;

    var
        ShowRefTxt: Boolean;
        SizeCaption: array[20] of Code[10];
        DiffTxt: Label 'Diff.';
        RefTxt: Label 'Ref.';
        DiffSize01Style: Text;
        DiffSize02Style: Text;
        DiffSize03Style: Text;
        DiffSize04Style: Text;
        DiffSize05Style: Text;
        DiffSize06Style: Text;
        DiffSize07Style: Text;
        DiffSize08Style: Text;
        DiffSize09Style: Text;
        DiffSize10Style: Text;
        DiffSize11Style: Text;
        DiffSize12Style: Text;
        DiffSize13Style: Text;
        DiffSize14Style: Text;
        DiffSize15Style: Text;
        DiffSize16Style: Text;
        DiffSize17Style: Text;
        DiffSize18Style: Text;
        DiffSize19Style: Text;
        DiffSize20Style: Text;

    local procedure ShowSize(BETFNAdmeasProdRcdgLnParam: Record "BET FN Admeas Prod Rcdg Ln")
    var
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        RecordRef: RecordRef;
        FieldNo: Integer;
        i: Integer;
    begin
        Clear(SizeCaption);

        BETFNAdmeasProdRcdgLn.Reset();
        BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdRcdgLnParam."Admeas. Prod. Dev. Doc. No.");
        BETFNAdmeasProdRcdgLn.SetRange("Recording No.", BETFNAdmeasProdRcdgLnParam."Recording No.");
        BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Size);
        if BETFNAdmeasProdRcdgLn.FindFirst() then begin
            RecordRef.GetTable(BETFNAdmeasProdRcdgLn);
            i := 1;
            for FieldNo := BETFNAdmeasProdRcdgLn.FieldNo("Size 1") to BETFNAdmeasProdRcdgLn.FieldNo("Size 20") do begin
                SizeCaption[i] := Format(RecordRef.Field(FieldNo));
                i += 1;
            end;
        end;
    end;

    local procedure GetCaptionClassValue(FieldNo: Integer; PreFix: Text): Text
    begin
        if (SizeCaption[FieldNo] = Format(FieldNo)) or (SizeCaption[FieldNo] = '') then
            exit(' ');

        if PreFix <> '' then
            exit(PreFix + ' ' + SizeCaption[FieldNo])
        else
            exit(SizeCaption[FieldNo]);
    end;

    /// <summary>
    /// Set Show References.
    /// </summary>
    /// <param name="Set">Boolean.</param>
    procedure SetShowReferences(Set: Boolean)
    begin
        ShowRefTxt := Set;
        CurrPage.Update(false);
    end;

    local procedure FieldEmphasis(BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln")
    begin
        // beterna FD 25.07.17
        Clear(DiffSize01Style);
        Clear(DiffSize02Style);
        Clear(DiffSize03Style);
        Clear(DiffSize04Style);
        Clear(DiffSize05Style);
        Clear(DiffSize06Style);
        Clear(DiffSize07Style);
        Clear(DiffSize08Style);
        Clear(DiffSize09Style);
        Clear(DiffSize10Style);
        Clear(DiffSize11Style);
        Clear(DiffSize12Style);
        Clear(DiffSize13Style);
        Clear(DiffSize14Style);
        Clear(DiffSize15Style);
        Clear(DiffSize16Style);
        Clear(DiffSize17Style);
        Clear(DiffSize18Style);
        Clear(DiffSize19Style);
        Clear(DiffSize20Style);

        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, '0', BETFNAdmeasProdRcdgLn."Reference 1", BETFNAdmeasProdRcdgLn."Reference 2", BETFNAdmeasProdRcdgLn."Difference 1", DiffSize01Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 1", BETFNAdmeasProdRcdgLn."Reference 2", BETFNAdmeasProdRcdgLn."Reference 3", BETFNAdmeasProdRcdgLn."Difference 2", DiffSize02Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 2", BETFNAdmeasProdRcdgLn."Reference 3", BETFNAdmeasProdRcdgLn."Reference 4", BETFNAdmeasProdRcdgLn."Difference 3", DiffSize03Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 3", BETFNAdmeasProdRcdgLn."Reference 4", BETFNAdmeasProdRcdgLn."Reference 5", BETFNAdmeasProdRcdgLn."Difference 4", DiffSize04Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 4", BETFNAdmeasProdRcdgLn."Reference 5", BETFNAdmeasProdRcdgLn."Reference 6", BETFNAdmeasProdRcdgLn."Difference 5", DiffSize05Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 5", BETFNAdmeasProdRcdgLn."Reference 6", BETFNAdmeasProdRcdgLn."Reference 7", BETFNAdmeasProdRcdgLn."Difference 6", DiffSize06Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 6", BETFNAdmeasProdRcdgLn."Reference 7", BETFNAdmeasProdRcdgLn."Reference 8", BETFNAdmeasProdRcdgLn."Difference 7", DiffSize07Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 7", BETFNAdmeasProdRcdgLn."Reference 8", BETFNAdmeasProdRcdgLn."Reference 9", BETFNAdmeasProdRcdgLn."Difference 8", DiffSize08Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 8", BETFNAdmeasProdRcdgLn."Reference 9", BETFNAdmeasProdRcdgLn."Reference 10", BETFNAdmeasProdRcdgLn."Difference 9", DiffSize09Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 9", BETFNAdmeasProdRcdgLn."Reference 10", BETFNAdmeasProdRcdgLn."Reference 11", BETFNAdmeasProdRcdgLn."Difference 10", DiffSize10Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 10", BETFNAdmeasProdRcdgLn."Reference 11", BETFNAdmeasProdRcdgLn."Reference 12", BETFNAdmeasProdRcdgLn."Difference 11", DiffSize11Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 11", BETFNAdmeasProdRcdgLn."Reference 12", BETFNAdmeasProdRcdgLn."Reference 13", BETFNAdmeasProdRcdgLn."Difference 12", DiffSize12Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 12", BETFNAdmeasProdRcdgLn."Reference 13", BETFNAdmeasProdRcdgLn."Reference 14", BETFNAdmeasProdRcdgLn."Difference 13", DiffSize13Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 13", BETFNAdmeasProdRcdgLn."Reference 14", BETFNAdmeasProdRcdgLn."Reference 15", BETFNAdmeasProdRcdgLn."Difference 14", DiffSize14Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 14", BETFNAdmeasProdRcdgLn."Reference 15", BETFNAdmeasProdRcdgLn."Reference 16", BETFNAdmeasProdRcdgLn."Difference 15", DiffSize15Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 15", BETFNAdmeasProdRcdgLn."Reference 16", BETFNAdmeasProdRcdgLn."Reference 17", BETFNAdmeasProdRcdgLn."Difference 16", DiffSize16Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 16", BETFNAdmeasProdRcdgLn."Reference 17", BETFNAdmeasProdRcdgLn."Reference 18", BETFNAdmeasProdRcdgLn."Difference 17", DiffSize17Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 17", BETFNAdmeasProdRcdgLn."Reference 18", BETFNAdmeasProdRcdgLn."Reference 19", BETFNAdmeasProdRcdgLn."Difference 18", DiffSize18Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 18", BETFNAdmeasProdRcdgLn."Reference 19", BETFNAdmeasProdRcdgLn."Reference 20", BETFNAdmeasProdRcdgLn."Difference 19", DiffSize19Style);
        BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, BETFNAdmeasProdRcdgLn."Reference 19", BETFNAdmeasProdRcdgLn."Reference 20", '0', BETFNAdmeasProdRcdgLn."Difference 20", DiffSize20Style);

    end;
}
