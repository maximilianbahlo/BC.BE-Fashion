/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
report 5079301 "BET FN Quality Check Report"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/QualityCheckReport.rdlc';
    Caption = 'Inspection Report';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Quality Check Header" = r,
                      tabledata "BET FN Quality Check Line" = r,
                      tabledata "BET FN Quality Check Line Crit" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item Variant" = r;

    dataset
    {
        dataitem("Quality Check Header"; "BET FN Quality Check Header")
        {
            DataItemTableView = sorting("No.");
            column(Quality_Check_Header_No; "Quality Check Header"."No.")
            {
            }
            column(CompanyInfo__Phone_No__; CompanyInfo_GT."Phone No.")
            {
            }
            column(CompanyInfo__Fax_No__; CompanyInfo_GT."Fax No.")
            {
            }
            column(CompanyInfo__VAT_Registration_No__; CompanyInfo_GT."VAT Registration No.")
            {
            }
            column(CompanyInfo__Giro_No__; CompanyInfo_GT."Giro No.")
            {
            }
            column(CompanyInfo__Bank_Name_; CompanyInfo_GT."Bank Name")
            {
            }
            column(CompanyInfo__Bank_Account_No__; CompanyInfo_GT."Bank Account No.")
            {
            }
            column(CompanyInfo_Picture; CompanyInfo_GT.Picture)
            {
            }
            column(CompanyInfoCity; CompanyInfo_GT.City)
            {
            }
            dataitem("Quality Check Line"; "BET FN Quality Check Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                PrintOnlyIfDetail = false;
                RequestFilterFields = "Item No.", Colour;
                column(SupplierText_G; SupplierText_G)
                {
                }
                column(OrderText_G; OrderText_G)
                {
                }
                column(ItemText_G; ItemText_G)
                {
                }
                column(AttributeText_G; AttributeText_G)
                {
                }
                column(ItemNameText_G; ItemNameText_G)
                {
                }
                column(QuantityText_G; QuantityText_G)
                {
                }
                column(WeightText1_G; WeightText1_G)
                {
                }
                column(WeightText2_G; WeightText2_G)
                {
                }
                column(QualityCheckNo; QualityCheckHeader_GT."No.")
                {
                }
                column(OrderNo; QualityCheckHeader_GT."Order No.")
                {
                }
                column(WhseRecNo; QualityCheckHeader_GT."Whse. Receipt No.")
                {
                }
                column(Released; "Quality Check Line".Released)
                {
                }
                column(ReleaseDate; "Quality Check Line"."Release Date")
                {
                }
                column(ItemNo; QualityCheckHeader_GT."Item No.")
                {
                }
                column(QualityCheckNoLbl; QualityCheckNoLbl)
                {
                }
                column(SupplierLbl; SupplierLbl)
                {
                }
                column(OrderWhseReceiptLbl; OrderWhseReceiptLbl)
                {
                }
                column(DelivQtyLbl; DelivQtyLbl)
                {
                }
                column(ArtAttributesLbl; ArtAttributesLbl)
                {
                }
                column(ArtNoLbl; ArtNoLbl)
                {
                }
                column(ReportLbl; ReportLbl)
                {
                }
                column(CriteriaLbl; CriteriaLbl)
                {
                }
                column(CheckOkLbl; CheckOkLbl)
                {
                }
                column(CheckMinorLbl; CheckMinorLbl)
                {
                }
                column(CheckNotOkLbl; CheckNotOkLbl)
                {
                }
                column(CheckRevLbl; CheckRevLbl)
                {
                }
                column(MeasBy_Lbl; MeasBy_Lbl)
                {
                }
                column(CheckBy_Lbl; CheckBy_Lbl)
                {
                }
                column(CheckDate_Lbl; CheckDate_Lbl)
                {
                }
                column(ApprBy_Lbl; ApprBy_Lbl)
                {
                }
                column(LineNo; "Quality Check Line"."Line No.")
                {
                }
                column(DelReleasedLbl; DelReleasedLbl)
                {
                }
                column(ItemDesc; "Quality Check Line"."Item Description")
                {
                }
                column(ItemDesc_Label; "Quality Check Line".FieldCaption("Item Description"))
                {
                }
                dataitem("Ass. Quality Check Line Crit."; "BET FN Quality Check Line Crit")
                {
                    DataItemLink = "Source No." = field("Document No."), "Source Line No." = field("Line No.");
                    DataItemTableView = sorting("Source Type", "Source Line No.", "Source No.", "Criteria Line No.") where("Source Type" = const(5407591));
                    column(CheckOk; OK_G[1])
                    {
                    }
                    column(CheckOkMinorDefects; OK_G[2])
                    {
                    }
                    column(CheckNotOk; OK_G[3])
                    {
                    }
                    column(PostProcNeeded; OK_G[4])
                    {
                    }
                    column(Comment_G; Comment_G)
                    {
                    }
                    column(Criteria_G; Criteria_G)
                    {
                    }
                    column(CheckDate; "Ass. Quality Check Line Crit."."Check Date")
                    {
                    }
                    column(CheckedByUser; "Ass. Quality Check Line Crit."."Checked by User")
                    {
                    }
                    column(MeasByName; "Ass. Quality Check Line Crit."."Measured by Name")
                    {
                    }
                    column(ApprByName; "Ass. Quality Check Line Crit."."Approved By Name")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        Clear(OK_G);
                        case true of
                            "Check o.k.":
                                OK_G[1] := 'X';
                            "Check o.k. (minor defects)":
                                OK_G[2] := 'X';
                            "Check not o.k.":
                                OK_G[3] := 'X';
                        end;

                        Comment_G := ConvertStr(Comment, '\', ' ');

                        Criteria_G := '';
                        CalcFields("Quality Check Criteria Descr.");
                        Criteria_G := CopyStr("Quality Check Criteria Descr.", 1, MaxStrLen(Criteria_G));
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    ColoursAssigned_LT: Record "BET FN Colours Assigned";
                    QualityCheck_LT: Record "BET FN Quality Check Header";
                    ItemVariant_LT: Record "Item Variant";
                    ColourText_L: Text[60];
                begin
                    QualityCheck_LT.Get("Document No.");
                    CalcFields("Colour Text");

                    ItemVariant_LT.Get("Item No.", "Variant Code");

                    if QualityCheckHeader_GT."No." <> "Quality Check Line"."Document No." then
                        QualityCheckHeader_GT.Get("Quality Check Line"."Document No.");

                    //Lieferant
                    SupplierText_G := StrSubstNo(FormatTxt, QualityCheck_LT."Vendor Name", QualityCheck_LT."Buy-from Vendor No.");

                    //Bestellung
                    OrderText_G := StrSubstNo(Format2Txt, QualityCheck_LT."Order No.", QualityCheck_LT."Whse. Receipt No.");

                    //Artikelnr.
                    ItemText_G := StrSubstNo(Format3Txt, "Item No.");

                    //Farbübersetzung
                    ColourText_L := "Colour Text";
                    if CurrReport.Language() = 1033 then
                        if ColoursAssigned_LT.Get("Item No.", Colour) then
                            ColourText_L := ColoursAssigned_LT."Colour Description";

                    //Artikelattribute
                    AttributeText_G := StrSubstNo(Format4Txt, Colour, ColourText_L, "Size Run", Size);


                    //Artikelname
                    ItemNameText_G := StrSubstNo(Format2Txt, "Item Description", QualityCheck_LT."Vendor Name");

                    //Menge geliefert
                    QuantityText_G := Format("Qty. Received");

                    //Gewichte
                    WeightText1_G := '';
                    if "Net Weight in kg" <> 0 then
                        WeightText1_G := StrSubstNo(WeightLbl, "Net Weight in kg");

                    WeightText2_G := '';
                end;
            }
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

    trigger OnPreReport()
    begin
        CompanyInfo_GT.Get();
        CompanyInfo_GT.CalcFields(Picture);
    end;

    var
        QualityCheckHeader_GT: Record "BET FN Quality Check Header";
        CompanyInfo_GT: Record "Company Information";
        ApprBy_Lbl: Label 'Approved By';
        ArtAttributesLbl: Label 'Article Attributes';
        ArtNoLbl: Label 'Article No.';
        CheckBy_Lbl: Label 'Checked By';
        CheckDate_Lbl: Label 'Check Date';
        CheckMinorLbl: Label 'Minor Defects';
        CheckNotOkLbl: Label 'Not accepted';
        CheckOkLbl: Label 'Accepted';
        CheckRevLbl: Label 'Revision Needed';
        CriteriaLbl: Label 'Inspection Remarks';
        DelivQtyLbl: Label 'Delivered Quantity';
        DelReleasedLbl: Label 'Delivery Released (Yes/No) / Release Date';
        Format2Txt: Label '%1 / %2', Comment = '%1 %2';
        Format3Txt: Label '%1', Comment = '%1';
        Format4Txt: Label 'col. %1 %2, size run %3, size %4', Comment = '%1 %2 %3 %4';
        FormatTxt: Label '%1 (%2)', Comment = '%1 %2';
        MeasBy_Lbl: Label 'Measured By';
        OrderWhseReceiptLbl: Label 'Oder/Whse. Receipt';
        QualityCheckNoLbl: Label 'Quality Check No.';
        ReportLbl: Label 'INSPECTION Report';
        SupplierLbl: Label 'Supplier';
        WeightLbl: Label '%1 kg', Comment = '%1';
        OK_G: array[4] of Text;
        Criteria_G: Text[30];
        ItemText_G: Text[100];
        OrderText_G: Text[100];
        SupplierText_G: Text[100];
        WeightText1_G: Text[100];
        WeightText2_G: Text[100];
        ItemNameText_G: Text[200];
        AttributeText_G: Text[1024];
        Comment_G: Text[1024];
        QuantityText_G: Text[1024];
}

