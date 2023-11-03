/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
#pragma warning disable AL0432
page 5138652 "BET FN Planning View Card"
{
    UsageCategory = None;
    Caption = 'Planning View Card';
    DataCaptionExpression = '';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Planning View";

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - page will be removed in future updates';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Information)
                {
                    Caption = 'Information';
                    field("Planning Document No."; Rec."Planning Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Planning Document No.';
                        Editable = false;
                        Enabled = false;
                    }
                    field(Date; Rec.Date)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date.';
                        CaptionClass = IndexCaption_G[6];
                        Editable = false;
                        Enabled = false;
                    }
                    field("Index 1"; Rec."Index 1" + ' ' + Rec."Description 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 1.';
                        CaptionClass = IndexCaption_G[1];
                        Editable = false;
                        Enabled = false;
                        Visible = Index1Visible_G;
                    }
                    field("Index 2"; Rec."Index 2" + ' ' + Rec."Description 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 2.';
                        CaptionClass = IndexCaption_G[2];
                        Editable = false;
                        Enabled = false;
                        Visible = Index2Visible_G;
                    }
                    field("Index 3"; Rec."Index 3" + ' ' + Rec."Description 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 3.';
                        CaptionClass = IndexCaption_G[3];
                        Editable = false;
                        Enabled = false;
                        Visible = Index3Visible_G;
                    }
                    field("Index 4"; Rec."Index 4" + ' ' + Rec."Description 4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 4.';
                        CaptionClass = IndexCaption_G[4];
                        Editable = false;
                        Enabled = false;
                        Visible = Index4Visible_G;
                    }
                    field("Index 5"; Rec."Index 5" + ' ' + Rec."Description 5")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 5.';
                        CaptionClass = IndexCaption_G[5];
                        Editable = false;
                        Enabled = false;
                        Visible = Index5Visible_G;
                    }
                    field("Index 6"; Rec."Index 6" + ' ' + Rec."Description 6")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Index 6.';
                        CaptionClass = IndexCaption_G[6];
                        Editable = false;
                        Enabled = false;
                        Visible = Index6Visible_G;
                    }
                }
                group(Options)
                {
                    Caption = 'Options';
                    field("Show In Tsd."; ShowInTsd_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Show In Tsd.';
                        Caption = 'Values in thousand:';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Computation Option"; ComputationOption_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Computation Option.';
                        Caption = 'Computation';

                        trigger OnValidate()
                        begin
                            SetFixed();
                            CurrPage.Update();
                        end;
                    }
                    field(CorrectInv_control; CorrectInventory_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Correct Inventory';
                        ToolTip = 'Specifies Active: Negative Inventroy will be transcribed automatically to the limit and set on 0.';
                    }
                    field(ShowEmptyFields; EmptyFieldsVisible_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ShowEmptyFields.';
                        Caption = 'Show all fields';
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                }
            }
            group(GrossSalesValues)
            {
                Caption = 'Planning value calculation ';
                grid(GrossSalesValuesGrid)
                {
                    Caption = 'Key values';
                    GridLayout = Rows;
                    group(Control5079217)
                    {
                        ShowCaption = false;
                        field(PlanQtyText_G; PlanQtyLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the PlanQtyText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(RefQtyText_G; PrefYearQtyLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the RefQtyText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(PlanSalesText_G; PlanSalesLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the PlanSalesText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(RefSalesText_G; PrevYearSalesLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the RefSalesText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(PlanPurchText_G; PlanPurchaseLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the PlanPurchText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(RefPurchText_G; PrevYearPurchLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the RefPurchText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(PlanMarginText_G; PlanMarginLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the PlanMarginText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                        field(RefMarginText_G; PrevYearMarginLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the RefMarginText_G.';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                        }
                    }
                    group("Sal. Am. incl. Discount")
                    {
                        Caption = 'Sal. Am. incl. Discount';
                        field("''"; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the ''.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Dummy; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Dummy.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(SalesAmountIncDiscount; ValueArray_G[15])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the SalesAmountIncDiscount.';
                            Caption = 'Sales Amount inc. Discount';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sal. Am. incl. Discount", ValueArray_G[15] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field(Control5079238; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079238.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079237; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079237.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079239; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079239.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan Calc. Sales incl. Disc. %"; Rec."Plan Calc. Sales incl. Disc. %")
                        {
                            ApplicationArea = All;
                            DecimalPlaces = 1 : 1;
                            Editable = MarginEnabled_G;
                            Enabled = MarginEnabled_G;
                            ShowCaption = false;
                            ToolTip = 'Specifies WHR Calculation';

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Calc. Sales incl. Disc. %"; Rec."Ref. Calc. Sales incl. Disc. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("Sal. Am. Difference %")
                    {
                        Caption = 'Sal. Am. Difference %';
                        field("Plan Qty. Sale Diff. %"; Rec."Plan Qty. Sale Diff. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                            DecimalPlaces = 0 : 1;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field(Control5079230; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079230.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan Sal. Am. Difference %"; Rec."Plan Sal. Am. Difference %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                            //The property 'Caption' cannot be empty.
                            //Caption = '';
                            DecimalPlaces = 0 : 1;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field(Control5079243; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079243.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079245; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079245.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079242; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079242.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079241; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079241.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079240; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079240.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Realized Sales")
                    {
                        Caption = 'Realized Sales';
                        field("Plan Menge Umsatz"; ValueArray_G[1])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. SA.';
                            Caption = 'Plan Qty. SA';
                            DecimalPlaces = 0 : 0;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Sale", ValueArray_G[1] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge Umsatz"; ValueArray_G[2])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. SA.';
                            Caption = 'Ref. Qty. SA';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK Umsatz"; ValueArray_G[16])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan SA.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Amount", ValueArray_G[16] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK Umsatz"; ValueArray_G[17])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. SA.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK Umsatz"; ValueArray_G[35])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan PA.';
                            DecimalPlaces = 0 : 0;
                            Editable = PurchValuesEnabled_G;
                            Enabled = PurchValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost of Sales", ValueArray_G[35] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK Umsatz"; ValueArray_G[36])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. PA.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                        {
                            ApplicationArea = All;
                            DecimalPlaces = 1 : 1;
                            Editable = MarginEnabled_G;
                            Enabled = MarginEnabled_G;
                            ShowCaption = false;
                            ToolTip = 'Specifies Realized Calculation';

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Calc. Sales %"; Rec."Ref. Calc. Sales %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Calc. Sales %.';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group(Discount)
                    {
                        Caption = 'Discount';
                        field(Control5079232; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079232.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079231; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079231.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan VK Umsatz PÄ"; ValueArray_G[18])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Discount.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Discount", ValueArray_G[18] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK Umsatz PÄ"; ValueArray_G[19])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Discount.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079248; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079248.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079247; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079247.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079246; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079246.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079244; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079244.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Discount in %")
                    {
                        Caption = 'Discount in %';
                        field(Control5079234; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079234.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079233; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079233.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Discount %.';
                            Caption = '%';
                            DecimalPlaces = 1 : 1;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Sales Discount %"; Rec."Ref. Sales Discount %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Discount %.';
                            Caption = '%';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079252; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079252.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079251; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079251.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079250; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079250.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079249; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079249.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Receipt (Limit)")
                    {
                        Caption = 'Receipt (Limit)';
                        field("Plan Menge WE (Limit)"; ValueArray_G[3])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Purchase", ValueArray_G[3] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge WE (Limit)"; ValueArray_G[4])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK WE (Limit)"; ValueArray_G[20])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Am. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Am. Purchase", ValueArray_G[20] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK WE (Limit)"; ValueArray_G[21])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Am. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK WE (Limit)"; ValueArray_G[37])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Cost Am. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = PurchValuesEnabled_G;
                            Enabled = PurchValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost Am. Purchase", ValueArray_G[37] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK WE (Limit)"; ValueArray_G[38])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Cost Am. Purchase (Limit).';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Calc. Purchase %.';
                            DecimalPlaces = 1 : 1;
                            Editable = MarginEnabled_G;
                            Enabled = MarginEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Calc. Purchase %"; Rec."Ref. Calc. Purchase %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("Gross Sales Price Reduction")
                    {
                        Caption = 'Gross Sales Price Reduction';
                        field(Control5079254; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079254.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079253; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079253.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan VK BPA"; ValueArray_G[22])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan VK BPA.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Gross Sales Pr. Reduction", ValueArray_G[22] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK BPA"; ValueArray_G[23])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Vgl. VK BPA.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079258; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079258.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079257; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079257.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079256; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079256.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079255; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079255.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("G.S.P. Reduction %")
                    {
                        Caption = 'G.S.P. Reduction %';
                        field(Control5079260; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079260.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079259; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079259.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan VK BPA %"; Rec."Plan Gross Sales Pr. Red. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan VK BPA %.';
                            Caption = '%';
                            DecimalPlaces = 1 : 1;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Gross Sales Pr. Red. %"; Rec."Ref. Gross Sales Pr. Red. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Gross Sales Pr. Red. %.';
                            Caption = '%';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079264; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079264.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079263; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079263.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079262; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079262.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079261; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079261.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Initial Inventory")
                    {
                        Caption = 'Initial Inventory';
                        field("Plan Menge Anfangsbestand"; ValueArray_G[5])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Init. Inv.", ValueArray_G[5] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge Anfangsbestand"; ValueArray_G[6])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK Anfangsbestand"; ValueArray_G[24])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Init. Inv.", ValueArray_G[24] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK Anfangsbestand"; ValueArray_G[25])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK Anfangsbestand"; ValueArray_G[39])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Cost Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = PurchValuesEnabled_G;
                            Enabled = PurchValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost Init. Inv.", ValueArray_G[39] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK Anfangsbestand"; ValueArray_G[40])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Cost Initital Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan Calc. Init. Inv. %"; Rec."Plan Calc. Init. Inv. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                            DecimalPlaces = 1 : 1;
                            Editable = MarginEnabled_G;
                            Enabled = MarginEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Calc. Init. Inv. %"; Rec."Ref. Calc. Init. Inv. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("Closing Inventory")
                    {
                        Caption = 'Closing Inventory';
                        field("Plan Menge Endbestand"; ValueArray_G[7])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Closing Inv.", ValueArray_G[7] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge Endbestand"; ValueArray_G[8])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK Endbestand"; ValueArray_G[26])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Closing Inv.", ValueArray_G[26] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK Endbestand"; ValueArray_G[27])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK Endbestand"; ValueArray_G[41])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Cost Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = PurchValuesEnabled_G;
                            Enabled = PurchValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost Closing Inv.", ValueArray_G[41] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK Endbestand"; ValueArray_G[42])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Cost Closing Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan Calc. Closing Inv. %"; Rec."Plan Calc. Closing Inv. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Calc. Closing Inv. %.';
                            DecimalPlaces = 1 : 1;
                            Editable = MarginEnabled_G;
                            Enabled = MarginEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. Calc. Closing Inv. %"; Rec."Ref. Calc. Closing Inv. %")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Calc. Closing Inv. %.';
                            DecimalPlaces = 1 : 1;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("Inventory Change")
                    {
                        Caption = 'Inventory Change';
                        field("Plan Menge Lageränderung"; ValueArray_G[9])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = QuantityEnabled_G;
                            Enabled = QuantityEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Inv. Change", ValueArray_G[9] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge Lageränderung"; ValueArray_G[10])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK Lageränderung"; ValueArray_G[28])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = SalesValuesEnabled_G;
                            Enabled = SalesValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Inv. Change", ValueArray_G[28] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK Lageränderung"; ValueArray_G[29])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK Lageränderung"; ValueArray_G[43])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Cost Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = PurchValuesEnabled_G;
                            Enabled = PurchValuesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost Inv. Change", ValueArray_G[43] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK Lageränderung"; ValueArray_G[44])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Cost Inventory Change.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079268; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079268.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079267; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079267.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Average Inventory")
                    {
                        Caption = 'Average Inventory';
                        field("Plan Menge DS-Bestand"; ValueArray_G[11])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Qty. Average Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Qty. Avg. Inv.", ValueArray_G[11] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. Menge DS-Bestand"; ValueArray_G[12])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Qty. Average Inventory.';
                            CaptionClass = Format(ValueArray_G[11]);
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan VK DS-Bestand"; ValueArray_G[30])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Sales Average Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Sales Avg. Inv.", ValueArray_G[30] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. VK DS-Bestand"; ValueArray_G[31])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Sales Average Inventory.';
                            CaptionClass = Format(ValueArray_G[30]);
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan EK DS-Bestand"; ValueArray_G[45])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan Cost Average Inventory.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                Rec.Validate("Plan Cost Avg. Inv.", ValueArray_G[45] * Multiplier_G);
                                CurrPage.Update();
                            end;
                        }
                        field("Vgl. EK DS-Bestand"; ValueArray_G[46])
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. Cost Average Inventory.';
                            CaptionClass = Format(ValueArray_G[45]);
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079266; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079266.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079265; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079265.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("Average Prices")
                    {
                        Caption = 'Average Prices';
                    }
                    group("- Realized Sal. Amt.")
                    {
                        Caption = '- Realized Sal. Amt.';
                        field(Control5079271; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079271.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079270; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079270.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan S.Price Sales"; Rec."Plan S.Price Sales")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan S.Price Sales.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. S.Price Sales"; Rec."Ref. S.Price Sales")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. S.Price Sales.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan P.Price Sales"; Rec."Plan P.Price Sales")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan P.Price Sales.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. P.Price Sales"; Rec."Ref. P.Price Sales")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. P.Price Sales.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("- Sales Amt. incl. Discount")
                    {
                        Caption = '- Sales Amt. incl. Discount';
                        field(Control5079280; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079280.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079279; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079279.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan S.Price incl. Discount"; Rec."Plan S.Price incl. Discount")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. S.Price incl. Discount"; Rec."Ref. S.Price incl. Discount")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field(Control5079289; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079289.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079288; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079288.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                    }
                    group("- Receipt")
                    {
                        Caption = '- Receipt';
                        field(Control5079282; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079282.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079281; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079281.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan S.Price Purchase"; Rec."Plan S.Price Purchase")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan S.Price Purchase.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. S.Price Purchase"; Rec."Ref. S.Price Purchase")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. S.Price Purchase.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan P.Price Purchase"; Rec."Plan P.Price Purchase")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan P.Price Purchase.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. P.Price Purchase"; Rec."Ref. P.Price Purchase")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. P.Price Purchase.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("- Initial Inventory")
                    {
                        Caption = '- Initial Inventory';
                        field(Control5079284; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079284.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079283; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079283.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan S.Price Init. Inv."; Rec."Plan S.Price Init. Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. S.Price Init. Inv."; Rec."Ref. S.Price Init. Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan P.Price Init. Inv."; Rec."Plan P.Price Init. Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. P.Price Init. Inv."; Rec."Ref. P.Price Init. Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                    group("- Closing Inventoy")
                    {
                        Caption = '- Closing Inventoy';
                        field(Control5079286; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079286.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field(Control5079285; '')
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Control5079285.';
                            Caption = 'Dummy';
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                            Visible = EmptyFieldsVisible_G;
                        }
                        field("Plan S.Price Closing Inv."; Rec."Plan S.Price Closing Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. S.Price Closing Inv."; Rec."Ref. S.Price Closing Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                        field("Plan P.Price Closing Inv."; Rec."Plan P.Price Closing Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                            Editable = PricesEnabled_G;
                            Enabled = PricesEnabled_G;
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Ref. P.Price Closing Inv."; Rec."Ref. P.Price Closing Inv.")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                            DecimalPlaces = 2 : 2;
                            Editable = false;
                            Enabled = false;
                            ShowCaption = false;
                        }
                    }
                }
                group(RIT)
                {
                    Caption = 'RIT';
                    field("Plan Inv. Turnover"; Rec."Plan Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Inv. Turnover.';
                        CaptionClass = RITText_G;
                        Caption = 'RIT';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Enabled = false;
                    }
                    field("Ref. Inv. Turnover"; Rec."Ref. Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Inv. Turnover.';
                        DecimalPlaces = 2 : 2;
                        Editable = false;
                        Enabled = false;
                    }
                }
            }
            group(Mengen)
            {
                Caption = 'Mengen';
                Visible = false;
                field("Plan Qty. Closing Inv. %"; Rec."Plan Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = false;
                }
                field("Ref. Qty. Closing Inv. %"; Rec."Ref. Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = false;
                }
            }
            group("VK-Preise")
            {
                Caption = 'Sales Prices';
                Visible = false;
            }
            group("EK-Preise")
            {
                Caption = 'Purchase Prices';
                Visible = false;
            }
            group(Control1117300048)
            {
                ShowCaption = false;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Calc. RIT")
            {
                ApplicationArea = All;
                Caption = 'Calc. RIT';
                Tooltip = 'Calc. RIT';
                Image = Calculate;

                trigger OnAction()
                begin
                    CalcInvStockRotation();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Calc. RIT_Promoted"; "Calc. RIT")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowDim();
        GetFixed();
    end;

    trigger OnAfterGetRecord()
    var
        InTsdTxt: Label '(in Tsd.)';
    begin
        if ShowInTsd_G then begin
            Multiplier_G := 1000;
            TsdText_G := InTsdTxt;
        end
        else begin
            Multiplier_G := 1;
            TsdText_G := '';
        end;
        SetSourceExpressions(Multiplier_G);
    end;

    trigger OnInit()
    begin
        ShowInTsd_G := false;
        EmptyFieldsVisible_G := true;
    end;

    trigger OnOpenPage()
    var
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanDoc_LT: Record "BET FN Planning Document";
        Purchaser_LT: Record "Salesperson/Purchaser";
        RITSaleTxt: Label 'RIT (Sale)';
        RITPurchaseTxt: Label 'RIT (Purchase)';
    begin
        PlanSetup_LT.Get();

        //### LUG optional VK oder EK:
        case PlanSetup_LT."Calculation RIT" of
            PlanSetup_LT."Calculation RIT"::Sale:
                RITText_G := RITSaleTxt;
            PlanSetup_LT."Calculation RIT"::Purchase:
                RITText_G := RITPurchaseTxt;
        end;

        //### Abhängigkeiten der Berechnung anzeigen:
        PlanDoc_LT.Get(Rec."Planning Document No.");

        //### LUG fest: EK
        LUGText_G := 'EK';

        //### Bestandsberechnung ein/aus
        /*
        case PlanDoc_LT."Fixed Value" of
          PlanDoc_LT."Fixed Value"::Umsatz, PlanDoc_LT."Fixed Value"::WE :
            CalcWithInventory_G := true;
          PlanDoc_LT."Fixed Value"::Bestand :
            CalcWithInventory_G := false;
        end;
        */
        CorrectInventory_G := PlanDoc_LT."Correct Inventory";

        //### Einstellungen der Berechnungsmatrix prüfen und entsprechende Spalten fixieren
        GetFixed();

        //### Caption des Fensters um Belegbeschreibung + Einkäufer erweitern
        if PlanDoc_LT.Description <> '' then
            CurrPage.Caption(CurrPage.Caption() + ' - ' + PlanDoc_LT.Description);
        if PlanDoc_LT."Purchaser Code" <> '' then begin
            Purchaser_LT.Get(PlanDoc_LT."Purchaser Code");
            CurrPage.Caption(CurrPage.Caption() + ' - ' + Purchaser_LT.Name);
        end;

        //SetInventoryControlsEnabled(CalcWithInventory_G);

        Index1Visible_G := (Rec."Index 1" <> '');
        Index2Visible_G := (Rec."Index 2" <> '');
        Index3Visible_G := (Rec."Index 3" <> '');
        Index4Visible_G := (Rec."Index 4" <> '');
        Index5Visible_G := (Rec."Index 5" <> '');
        Index6Visible_G := (Rec."Index 6" <> '');

    end;

    var
        Multiplier_G: Integer;
        ComputationOption_G: Option "Wertplanung (VK fix)","Wertplanung (EK fix)","Wertplanung (Kalk. fix)","Mengenplanung (Werte fix)","Mengenplanung (Preise fix)";
        ValueArray_G: array[100] of Decimal;
        ShowInTsd_G: Boolean;
        CorrectInventory_G: Boolean;
        Index1Visible_G: Boolean;
        Index2Visible_G: Boolean;
        Index3Visible_G: Boolean;
        Index4Visible_G: Boolean;
        Index5Visible_G: Boolean;
        Index6Visible_G: Boolean;
        QuantityEnabled_G: Boolean;
        SalesValuesEnabled_G: Boolean;
        PurchValuesEnabled_G: Boolean;
        MarginEnabled_G: Boolean;
        PricesEnabled_G: Boolean;
        EmptyFieldsVisible_G: Boolean;
        IndexCaption_G: array[10] of Text;
        LUGText_G: Text[30];
        TsdText_G: Text[30];
        RITText_G: Text;
        PlanQtyLbl: Label 'Plan Quantity';
        PrefYearQtyLbl: Label 'Prev. Year Quantity';
        PlanSalesLbl: Label 'Plan Sales';
        PrevYearSalesLbl: Label 'Prev. Year Sales';
        PlanPurchaseLbl: Label 'Plan Purchase';
        PrevYearPurchLbl: Label 'Prev. Year Purchase';
        PlanMarginLbl: Label 'Plan Margin';
        PrevYearMarginLbl: Label 'Prev. Year Margin';

    procedure ShowDim()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.ShowDim(Rec."Planning Document No.", Rec."Planning Document Level", IndexCaption_G);
    end;

    procedure SetSourceExpressions(Tsd_P: Integer)
    begin
        //### Menge
        ValueArray_G[1] := Rec."Plan Qty. Sale" / Tsd_P;
        ValueArray_G[2] := Rec."Ref. Qty. Sale" / Tsd_P;
        ValueArray_G[3] := Rec."Plan Qty. Purchase" / Tsd_P;
        ValueArray_G[4] := Rec."Ref. Qty. Purchase" / Tsd_P;
        ValueArray_G[5] := Rec."Plan Qty. Init. Inv." / Tsd_P;
        ValueArray_G[6] := Rec."Ref. Qty. Init. Inv." / Tsd_P;
        ValueArray_G[7] := Rec."Plan Qty. Closing Inv." / Tsd_P;
        ValueArray_G[8] := Rec."Ref. Qty. Closing Inv." / Tsd_P;
        ValueArray_G[9] := Rec."Plan Qty. Inv. Change" / Tsd_P;
        ValueArray_G[10] := Rec."Ref. Qty. Inv. Change" / Tsd_P;
        ValueArray_G[11] := Rec."Plan Qty. Avg. Inv." / Tsd_P;
        ValueArray_G[12] := Rec."Ref. Qty. Avg. Inv." / Tsd_P;

        //### VK
        ValueArray_G[15] := Rec."Plan Sal. Am. incl. Discount" / Tsd_P;
        ValueArray_G[16] := Rec."Plan Sales Amount" / Tsd_P;
        ValueArray_G[17] := Rec."Ref. Sales Amount" / Tsd_P;
        ValueArray_G[18] := Rec."Plan Sales Discount" / Tsd_P;
        ValueArray_G[19] := Rec."Ref. Sales Discount" / Tsd_P;
        ValueArray_G[20] := Rec."Plan Sales Am. Purchase" / Tsd_P;
        ValueArray_G[21] := Rec."Ref. Sales Am. Purchase" / Tsd_P;
        ValueArray_G[22] := Rec."Plan Gross Sales Pr. Reduction" / Tsd_P;
        ValueArray_G[23] := Rec."Ref. Gross Sales Pr. Reduction" / Tsd_P;
        ValueArray_G[24] := Rec."Plan Sales Init. Inv." / Tsd_P;
        ValueArray_G[25] := Rec."Ref. Sales Init. Inv." / Tsd_P;
        ValueArray_G[26] := Rec."Plan Sales Closing Inv." / Tsd_P;
        ValueArray_G[27] := Rec."Ref. Sales Closing Inv." / Tsd_P;
        ValueArray_G[28] := Rec."Plan Sales Inv. Change" / Tsd_P;
        ValueArray_G[29] := Rec."Ref. Sales Inv. Change" / Tsd_P;
        ValueArray_G[30] := Rec."Plan Sales Avg. Inv." / Tsd_P;
        ValueArray_G[31] := Rec."Ref. Sales Avg. Inv." / Tsd_P;

        //### EK
        ValueArray_G[35] := Rec."Plan Cost of Sales" / Tsd_P;
        ValueArray_G[36] := Rec."Ref. Cost of Sales" / Tsd_P;
        ValueArray_G[37] := Rec."Plan Cost Am. Purchase" / Tsd_P;
        ValueArray_G[38] := Rec."Ref. Cost Am. Purchase" / Tsd_P;
        ValueArray_G[39] := Rec."Plan Cost Init. Inv." / Tsd_P;
        ValueArray_G[40] := Rec."Ref. Cost Init. Inv." / Tsd_P;
        ValueArray_G[41] := Rec."Plan Cost Closing Inv." / Tsd_P;
        ValueArray_G[42] := Rec."Ref. Cost Closing Inv." / Tsd_P;
        ValueArray_G[43] := Rec."Plan Cost Inv. Change" / Tsd_P;
        ValueArray_G[44] := Rec."Ref. Cost Inv. Change" / Tsd_P;
        ValueArray_G[45] := Rec."Plan Cost Avg. Inv." / Tsd_P;
        ValueArray_G[46] := Rec."Ref. Cost Avg. Inv." / Tsd_P;
    end;

    procedure SetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        //### Controls:

        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);

        SetQuantityEditable(true);
        SetPricesEditable(true);
        SetSalesValueEditable(true);
        SetCostValueEditable(true);
        SetMarginEditable(true);

        case ComputationOption_G of
            0: //FixedBlock::"Menge und VK" :
                begin
                    SetQuantityEditable(false);
                    SetSalesValueEditable(false);
                    SetPricesEditable(false);
                    PlanDoc_LT.Margin := PlanDoc_LT.Margin::"Cost Value";
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::"Unit Price";
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::"Cost Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::Margin;
                end;
            1: // FixedBlock::"Menge und EK" :
                begin
                    SetQuantityEditable(false);
                    SetCostValueEditable(false);
                    SetPricesEditable(false);
                    PlanDoc_LT.Margin := PlanDoc_LT.Margin::"Sales Value";
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::"Sales Price";
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::"Sales Value";
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::Margin;
                end;
            2: // FixedBlock::"Menge und Spanne" :
                begin
                    SetQuantityEditable(false);
                    SetMarginEditable(false);
                    SetPricesEditable(false);
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::"Sales Price";
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::"Unit Price";
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::"Cost Value";
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::"Sales Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::"Sales Value";
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::"Cost Value";
                end;
            3: // FixedBlock::"Werte und Spanne" :
                begin
                    SetSalesValueEditable(false);
                    SetCostValueEditable(false);
                    SetMarginEditable(false);
                    // ### Matrix setzen:
                    PlanDoc_LT.Quantity := PlanDoc_LT.Quantity::Prices;
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::Quantity;
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::Quantity;
                end;
            4: // FixedBlock::"Preise und Spanne" :
                begin
                    SetPricesEditable(false);
                    SetMarginEditable(false);
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::"Cost Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::"Sales Value";
                    PlanDoc_LT.Quantity := PlanDoc_LT.Quantity::Values;
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::Quantity;
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::Quantity;
                end;
        end;
        PlanDoc_LT.Modify();
    end;

    procedure GetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanningFunctions_LC: Codeunit "BET FN Planning Functions";
    begin


        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);

        if PlanningFunctions_LC.CheckActualLine(PlanDoc_LT, Rec.Date) then begin
            SetQuantityEditable(false);
            SetPricesEditable(false);
            SetSalesValueEditable(false);
            SetCostValueEditable(false);
            SetMarginEditable(false);
        end else begin
            SetSalesValueEditable(true);
            SetPricesEditable(true);
            SetQuantityEditable(true);
            SetCostValueEditable(true);
            SetMarginEditable(true);

            begin
                if PlanDoc_LT.QuantityAndSalesValueFixed() then begin
                    ComputationOption_G := 0; //FixedBlock::"Menge und VK";
                    SetSalesValueEditable(false);
                    SetPricesEditable(false);
                    SetQuantityEditable(false);
                end;
                if PlanDoc_LT.QuantityAndSalesValueCostFixed() then begin
                    ComputationOption_G := 1; //FixedBlock::"Menge und EK";
                    SetCostValueEditable(false);
                    SetPricesEditable(false);
                    SetQuantityEditable(false);
                end;
                if PlanDoc_LT.QuantityAndMarginFixed() then begin
                    ComputationOption_G := 2; //FixedBlock::"Menge und Spanne";
                    SetMarginEditable(false);
                    SetQuantityEditable(false);
                    SetPricesEditable(false);
                end;
                if PlanDoc_LT.ValuesFixed() then begin
                    ComputationOption_G := 3; //FixedBlock::"Werte und Spanne";
                    SetSalesValueEditable(false);
                    SetCostValueEditable(false);
                    SetMarginEditable(false);
                end;
                if PlanDoc_LT.PricesFixed() then begin
                    ComputationOption_G := 4; //FixedBlock::"Preise und Spanne";
                    SetPricesEditable(false);
                    SetMarginEditable(false);
                end;
            end;
        end;
    end;

    procedure SetQuantityEditable(editable_P: Boolean)
    begin
        QuantityEnabled_G := editable_P;
    end;

    procedure SetPricesEditable(editable_P: Boolean)
    begin
        PricesEnabled_G := editable_P;
    end;

    procedure SetSalesValueEditable(editable_P: Boolean)
    begin
        SalesValuesEnabled_G := editable_P;
    end;

    procedure SetCostValueEditable(editable_P: Boolean)
    begin
        PurchValuesEnabled_G := editable_P;
    end;

    procedure SetMarginEditable(editable_P: Boolean)
    begin
        MarginEnabled_G := editable_P;
    end;

    procedure CalcInvStockRotation()
    var
        PL3_Functions_LC: Codeunit "BET FN Planning Functions";
    begin
        PL3_Functions_LC.CalcInvStockRotation(Rec);
        PL3_Functions_LC.CalcInvStockRotationVJ(Rec);

        //### nicht als 'geändert' (rot) anzeigen
        //CurrPage.Update();

        Rec.Modify(false);
        CurrPage.Update(false);
    end;
}

