report 5079251 "Create Price Management Lines"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV FD 18.12.15 Preisverwaltungszeilen auf Farbebene
    // BEDAV FD 31.01.17 Optimierung Farbebene
    // beterna TK 25.04.2018 #1121 Code aus OnInit und OnPreReport in On PreDataItem verschoben
    // beterna FD 05.09.18  Kopplung In-Season <> Preisverwaltung mit Preisvorgabe

    Caption = 'Create Price Management Lines';
    ProcessingOnly = true;

    dataset
    {
        dataitem(PriceManagement; "Price Management")
        {
            DataItemTableView = SORTING("No.");
            dataitem(Item; Item)
            {
                DataItemTableView = SORTING("Item Category Code");
                RequestFilterFields = "No.", "Vendor Item No.", "Vendor No.", Division, "Main Waregroup", "Item Category Code", Season;
                dataitem("Colours Assigned"; "Colours Assigned")
                {
                    DataItemLink = "Item No." = FIELD("No.");
                    DataItemTableView = SORTING("Item No.", "Colour Code");

                    trigger OnAfterGetRecord()
                    begin
                        //BEDAV FD 18.12.15
                        if FashionSetup_GT."Default Reduction Level" = FashionSetup_GT."Default Reduction Level"::"Item Colour" then begin
                            PriceManagementLine_GT.Init();
                            PriceManagementLine_GT."Document No." := PriceManagement."No.";
                            No_G := No_G + 10000;
                            PriceManagementLine_GT."Line No." := No_G;
                            PriceManagementLine_GT.Validate("Item No.", Item."No.");
                            PriceManagementLine_GT.Validate("Colour Code", "Colours Assigned"."Colour Code");
                            PriceManagementLine_GT.Insert(true);
                            PriceManagementLine_GT.Validate("Reduction Method", PriceManagementLine_GT."Reduction Method"::"New Gross Sales Price");

                            // beterna FD 05.09.18...
                            if ProposeReductionValue_G > 0 then begin
                                PriceManagementLine_GT.Value := ProposeReductionValue_G;
                                PriceManagementLine_GT."New Label Price (LCY)" := PriceManagementLine_GT.Value;
                                PriceManagementLine_GT.Validate("Perform Reduction", true);
                            end;
                            // ...beterna FD 05.09.18
                            PriceManagementLine_GT.Modify(true);
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        //BEDAV FD 31.01.17...
                        if FashionSetup_GT."Default Reduction Level" <> FashionSetup_GT."Default Reduction Level"::"Item Colour" then
                            CurrReport.Skip();
                        //...BEDAV FD 31.01.17

                        SetFilter("Colour Code", Item.GetFilter("Colour Filter"));  // beterna FD 05.09.18
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if FashionSetup_GT."Default Reduction Level" = FashionSetup_GT."Default Reduction Level"::Item then begin
                        PriceManagementLine_GT.Init();
                        PriceManagementLine_GT."Document No." := PriceManagement."No.";
                        No_G := No_G + 10000;
                        PriceManagementLine_GT."Line No." := No_G;
                        PriceManagementLine_GT.Validate("Item No.", Item."No.");
                        PriceManagementLine_GT.Insert(true);
                        PriceManagementLine_GT.Validate("Reduction Method", PriceManagementLine_GT."Reduction Method"::"New Gross Sales Price");

                        // beterna FD 05.09.18...
                        if ProposeReductionValue_G > 0 then begin
                            PriceManagementLine_GT.Value := ProposeReductionValue_G;
                            PriceManagementLine_GT."New Label Price (LCY)" := PriceManagementLine_GT.Value;
                            PriceManagementLine_GT.Validate("Perform Reduction", true);
                        end;
                        // ...beterna FD 05.09.18

                        PriceManagementLine_GT.Modify(true);
                    end;

                    if not HideDialog_G then
                        DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPostDataItem()
                begin
                    if not HideDialog_G then
                        DialogMgt_GC.CloseDialog();
                end;

                trigger OnPreDataItem()
                var
                    CalculateLbl: Label 'Calculate: ';
                begin
                    PriceManagementLine_GT.Reset();
                    PriceManagementLine_GT.SetRange("Document No.", PriceManagement."No.");
                    if PriceManagementLine_GT.FindLast() then
                        No_G := PriceManagementLine_GT."Line No."
                    else
                        No_G := 0;

                    // beterna FD 05.09.18...
                    if CalledWithItemFilters_G then
                        CopyFilters(Item_GT);
                    // ...beterna FD 05.09.18

                    if not HideDialog_G then
                        DialogMgt_GC.OpenDialog(Item.Count(), CalculateLbl);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TestField(Status, Status::Open);  // beterna FD 05.09.18
            end;

            trigger OnPreDataItem()
            begin
                Clear(DialogMgt_GC);
                FashionSetup_GT.Get(); //BEDAV FD 18.12.15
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
        FashionSetup_GT: Record "Fashion Setup";
        PriceManagementLine_GT: Record "Price Management Line";
        Item_GT: Record Item;
        DialogMgt_GC: Codeunit "Dialog Mgt.";
        No_G: Integer;
        ProposeReductionValue_G: Decimal;
        HideDialog_G: Boolean;
        CalledWithItemFilters_G: Boolean;

    [Scope('OnPrem')]
    procedure HideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [Scope('OnPrem')]
    procedure SetReductionLine(var GrossSalesPriceRedLine_PT: Record "Price Management Line")
    begin
        GrossSalesPriceRedLine_PT.Reset();
        GrossSalesPriceRedLine_PT := PriceManagementLine_GT;
    end;

    [Scope('OnPrem')]
    procedure SetItemFilters(var Item_PT: Record Item)
    begin
        // beterna FD 05.09.18
        CalledWithItemFilters_G := true;
        Item_GT.CopyFilters(Item_PT);
    end;

    [Scope('OnPrem')]
    procedure SetProposeReductionValue(ReductionValue_P: Decimal)
    begin
        // beterna FD 05.09.18
        ProposeReductionValue_G := ReductionValue_P;
    end;
}

