/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
report 5138645 "BET FN Admeasurement Scale"
{
    ApplicationArea = All;
    UsageCategory = None;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/AdmeasurementScale.rdlc';
    Caption = 'Admeasurement Scale';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "Tenant Media" = rd,
                      tabledata "BET FN Admeasurement Scale" = r,
                      tabledata "BET FN Admeasurement Scale Ln" = r,
                      tabledata "BET FN Admeasurement Scale Txt" = r;

    dataset
    {
        dataitem("Admeasurement Scale"; "BET FN Admeasurement Scale")
        {
            DataItemTableView = sorting("Item No.", "Size Run");
            RequestFilterFields = "Item No.";
            column(Item_Description; "Admeasurement Scale".Description)
            {
            }
            column(Item__No__; "Admeasurement Scale"."Item No.")
            {
            }
            column(Admeasurement__No__; "Admeasurement Scale"."No.")
            {
            }
            column(WORKDATE; WorkDate())
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(Admeasurement_Scale___ItemCaption; Admeasurement_Scale___ItemCaptionLbl)
            {
            }
            column(Admeasurement_Scale_Caption; AdmeasurementScaleCaptionLbl)
            {
            }
            column(ItemCaption; ItemCaptionLbl)
            {
            }
            column(DateCaption; DateCaptionLbl)
            {
            }
            column(Admeasurement_Scale_Item_No_; "Item No.")
            {
            }
            column(Admeasurement_Scale_Size_Run; "Size Run")
            {
            }
            column(GradinRefSize; "Admeasurement Scale"."Gradin Reference Size")
            {
            }
            column(HidePicture; HidePicture_G)
            {
            }
            column(ItemPicture; TempTenantMedia_GTT.Content)
            {
            }
            dataitem("Admeasurement Scale Line"; "BET FN Admeasurement Scale Ln")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Item No.", "Size Run", "Line Type", "Line No.");
                column(LineType_AdmeasurementScaleLine; LineTypeOption_G)
                {
                }
                column(a; a)
                {
                }
                column(m; m)
                {
                }
                column(b; b)
                {
                }
                column(n; n)
                {
                }
                column(c; c)
                {
                }
                column(o; o)
                {
                }
                column(d; d)
                {
                }
                column(p; p)
                {
                }
                column(e; e)
                {
                }
                column(q; q)
                {
                }
                column(f; f)
                {
                }
                column(r; r)
                {
                }
                column(g; g)
                {
                }
                column(s; s)
                {
                }
                column(h; h)
                {
                }
                column(t; t)
                {
                }
                column(k; k)
                {
                }
                column(u; u)
                {
                }
                column(l; l)
                {
                }
                column(v; v)
                {
                }
                column(Admeasurement_Scale_Line_Description; Description)
                {
                }
                column(Admeasurement_Scale_Line__1_; "1")
                {
                }
                column(Admeasurement_Scale_Line_Tolerance; Tolerance)
                {
                }
                column(Admeasurement_Scale_Line__2_; "2")
                {
                }
                column(Admeasurement_Scale_Line__3_; "3")
                {
                }
                column(Admeasurement_Scale_Line__4_; "4")
                {
                }
                column(Admeasurement_Scale_Line__11_; "11")
                {
                }
                column(Admeasurement_Scale_Line__12_; "12")
                {
                }
                column(Admeasurement_Scale_Line__13_; "13")
                {
                }
                column(Admeasurement_Scale_Line__14_; "14")
                {
                }
                column(Admeasurement_Scale_Line__5_; "5")
                {
                }
                column(Admeasurement_Scale_Line__15_; "15")
                {
                }
                column(Admeasurement_Scale_Line__6_; "6")
                {
                }
                column(Admeasurement_Scale_Line__16_; "16")
                {
                }
                column(Admeasurement_Scale_Line__7_; "7")
                {
                }
                column(Admeasurement_Scale_Line__17_; "17")
                {
                }
                column(Admeasurement_Scale_Line__8_; "8")
                {
                }
                column(Admeasurement_Scale_Line__18_; "18")
                {
                }
                column(Admeasurement_Scale_Line__9_; "9")
                {
                }
                column(Admeasurement_Scale_Line__19_; "19")
                {
                }
                column(Admeasurement_Scale_Line__10_; "10")
                {
                }
                column(Admeasurement_Scale_Line__20_; "20")
                {
                }
                column(ToleranceCaption; ToleranceCaptionLbl)
                {
                }
                column(EmptyStringCaption; EmptyStringCaptionLbl)
                {
                }
                column(Admeasurement_Scale_Line_Item_No_; "Item No.")
                {
                }
                column(Admeasurement_Scale_Line_Size_Run; "Size Run")
                {
                }
                column(Admeasurement_Scale_Line_Line_Type; "Line Type")
                {
                }
                column(Admeasurement_Scale_Line_Line_No_; "Line No.")
                {
                }
                column(AdmeasurementCode_AdmeasurementScaleLine; "Admeasurement Scale Line"."Admeasurement Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    LineTypeOption_G := "Line Type";

                    if "Admeasurement Scale Line"."Line Type" = "Admeasurement Scale Line"."Line Type"::Size then begin
                        a := "Admeasurement Scale Line"."1";
                        b := "Admeasurement Scale Line"."2";
                        c := "Admeasurement Scale Line"."3";
                        d := "Admeasurement Scale Line"."4";
                        e := "Admeasurement Scale Line"."5";
                        f := "Admeasurement Scale Line"."6";
                        g := "Admeasurement Scale Line"."7";
                        h := "Admeasurement Scale Line"."8";
                        k := "Admeasurement Scale Line"."9";
                        l := "Admeasurement Scale Line"."10";
                        m := "Admeasurement Scale Line"."11";
                        n := "Admeasurement Scale Line"."12";
                        o := "Admeasurement Scale Line"."13";
                        p := "Admeasurement Scale Line"."14";
                        q := "Admeasurement Scale Line"."15";
                        r := "Admeasurement Scale Line"."16";
                        s := "Admeasurement Scale Line"."17";
                        t := "Admeasurement Scale Line"."18";
                        u := "Admeasurement Scale Line"."19";
                        v := "Admeasurement Scale Line"."20";
                    end;
                end;
            }
            dataitem("Admeasurement Scale Text"; "BET FN Admeasurement Scale Txt")
            {
                DataItemLink = "Item No." = field("Item No."), "Size Run" = field("Size Run");
                DataItemTableView = sorting("Item No.", "Size Run", "Line No.");
                column(Admeasurement_Scale_Text__Admeasurement_Scale_Text__Description; "Admeasurement Scale Text".Description)
                {
                }
                column(ZusatztextCaption; ZusatztextCaptionLbl)
                {
                }
                column(Admeasurement_Scale_Text_Item_No_; "Item No.")
                {
                }
                column(Admeasurement_Scale_Text_Size_Run; "Size Run")
                {
                }
                column(Admeasurement_Scale_Text_Line_No_; "Line No.")
                {
                }
            }

            trigger OnAfterGetRecord()
            var
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                RecRef_LT: RecordRef;
                InStream_L: InStream;
                OutStream_L: OutStream;
            begin
                Clear(TempBlob_GC);
                TempTenantMedia_GTT.Reset();
                TempTenantMedia_GTT.DeleteAll();
                RecRef_LT.GetTable("Admeasurement Scale");
                if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LT) then begin
                    TempBlob_GC.CreateInStream(InStream_L);
                    TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                    CopyStream(OutStream_L, InStream_L);
                    HidePicture_G := false;
                end else
                    HidePicture_G := true;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBlob_GC: Codeunit "Temp Blob";
        HidePicture_G: Boolean;
        a: Code[20];
        b: Code[20];
        c: Code[20];
        d: Code[20];
        e: Code[20];
        f: Code[20];
        g: Code[20];
        h: Code[20];
        k: Code[20];
        l: Code[20];
        m: Code[20];
        n: Code[20];
        o: Code[20];
        p: Code[20];
        q: Code[20];
        r: Code[20];
        s: Code[20];
        t: Code[20];
        u: Code[20];
        v: Code[20];
        LineTypeOption_G: Integer;
        Admeasurement_Scale___ItemCaptionLbl: Label 'Admeasurement Scale / Item';
        AdmeasurementScaleCaptionLbl: Label 'Admeasurement Scale';
        DateCaptionLbl: Label 'Date';
        EmptyStringCaptionLbl: Label '------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        ItemCaptionLbl: Label 'Item';
        PageCaptionLbl: Label 'Page';
        ToleranceCaptionLbl: Label 'Tolerance';
        ZusatztextCaptionLbl: Label 'Additional Text';
}

