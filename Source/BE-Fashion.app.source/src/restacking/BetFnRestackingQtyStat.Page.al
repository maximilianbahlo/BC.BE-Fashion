/// <summary>
/// [restacking]
/// </summary>
page 5594121 "BET FN Restacking Qty. Stat."
{
    Caption = 'Restacking Qty. Statistics';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Restacking Stat. Temp";
    SourceTableTemporary = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Code"; Rec.Code)
                {
                    Visible = false;
                    ToolTip = 'Specifies the Code.';
                }
                field(Grouping; Rec.Grouping)
                {
                    Visible = false;
                    ToolTip = 'Specifies the Grouping.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field(InventoryOld; Rec."Inventory old")
                {
                    ToolTip = 'Specifies the Location Inventory old.';
                }
                field(InventoryNew; Rec."Inventory new")
                {
                    ToolTip = 'Specifies the Location Inventory new.';
                }
                field(ToLocationCount; Rec."No. of To-Locations")
                {
                    ToolTip = 'Specifies the No. of To-Locations.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Functions Group")
            {
                Caption = 'Functions';
                action(EditQuantities)
                {
                    Caption = 'Edit Quantities';
                    Image = EditAdjustments;
                    ToolTip = 'Edit Quantities.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action EditQuantities2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        EditQty();
                    end;
                }
                action("Calculate Values")
                {
                    Caption = 'Calculate Values';
                    ToolTip = 'Calculate Values.';
                    Image = Calculate;

                    trigger OnAction()
                    begin
                        Calculate(DocumentNo_G, FromLocation_G);
                    end;
                }
            }
            group("<Action1117300008>")
            {
                Caption = 'Functions';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Functions Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(EditQuantities2)
                {
                    Caption = 'Edit Quantities';
                    Image = EditAdjustments;
                    ToolTip = 'Edit Quantities.';

                    trigger OnAction()
                    begin
                        EditQty();
                    end;
                }
                action(Action71512)
                {
                    Caption = 'Calculate Values';
                    Image = Calculate;
                    ToolTip = 'Calculate Values.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calculate Values';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        Calculate(DocumentNo_G, FromLocation_G);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref(EditQuantities_Promoted; EditQuantities)
                {
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnOpenPage()
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CalcValuesNow_Qst: Label 'Calculate values now?';
    begin
        if DocumentNo_G <> '' then
            if (FromLocationCode <> '') or (ToLocationCode <> '') then
                Calculate(DocumentNo_G, FromLocation_G)
            else
                if ConfirmManagement.GetResponse(CalcValuesNow_Qst, true) then
                    Calculate(DocumentNo_G, FromLocation_G);
    end;

    var
        FromLocation_G: Boolean;
        FromLocationCode: Code[10];
        ToLocationCode: Code[10];
        DocumentNo_G: Code[20];

    procedure SetLocations(FromLocationCode2: Code[10]; ToLocationCode2: Code[10])
    begin
        FromLocationCode := FromLocationCode2;
        ToLocationCode := ToLocationCode2;
    end;

    procedure SetParameter(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    begin
        DocumentNo_G := DocumentNo_P;
        FromLocation_G := FromLocation_P;
    end;

    procedure Calculate(DocumentNo_P: Code[20]; FromLocation_P: Boolean)
    var
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
        LastUpdate_L: DateTime;
        Dia_L: Dialog;
        ActCount_L: Integer;
        TotalCount_L: Integer;
        CalcValues_Lbl: Label 'Calculate Values...\@1@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        if DocumentNo_P = '' then
            exit;
        Rec.Reset();
        Rec.DeleteAll();
        RestackingInboundQuantity_LT.SetRange("Document No.", DocumentNo_P);
        RestackingInboundQuantity_LT.SetRange("To Ignore", false);
        RestackingInboundQuantity_LT.SetFilter("Variant Code", '<>%1', '');   // only size lines here

        if FromLocationCode <> '' then
            RestackingInboundQuantity_LT.SetRange("From-Location Code", FromLocationCode);

        if ToLocationCode <> '' then
            RestackingInboundQuantity_LT.SetRange("To-Location Code", ToLocationCode);

        if RestackingInboundQuantity_LT.FindSet() then begin
            Dia_L.Open(CalcValues_Lbl);
            TotalCount_L := RestackingInboundQuantity_LT.Count();
            LastUpdate_L := CurrentDateTime();
            repeat
                ActCount_L += 1;
                if (CurrentDateTime - LastUpdate_L) > 150 then begin
                    Dia_L.Update(1, Round((ActCount_L * TotalCount_L) / 10000, 1));
                    LastUpdate_L := CurrentDateTime();
                end;
                WriteEntry(RestackingInboundQuantity_LT, FromLocation_P);
            until RestackingInboundQuantity_LT.Next() = 0;
            Dia_L.Close();
        end;
    end;

    local procedure WriteEntry(InQty_PT: Record "BET FN Restacking Inbound"; FromLoc_P: Boolean)
    var
        ColToLoc_LT: Record "BET FN Restacking Col. To-Loc.";
        OutQty_LT: Record "BET FN Restacking Outbound";
        Loc1_L: Code[10];
        Loc2_L: Code[10];
        ItemNo: Code[20];
        Col_L: Code[56];
        Cod_L: array[4] of Code[80];
        Inv_L: array[4] of Decimal;
        TransQty_L: Decimal;
        Colour_Lbl: Label 'Colour';
        From_Lbl: Label 'from';
        To_Lbl: Label 'to';
        Des_L: array[4] of Text;
    begin
        // Gruppierung erstellen
        if FromLoc_P then begin
            Loc1_L := InQty_PT."From-Location Code";
            Loc2_L := InQty_PT."To-Location Code";
        end else begin
            Loc2_L := InQty_PT."From-Location Code";
            Loc1_L := InQty_PT."To-Location Code";
        end;

        if InQty_PT."Item No. 2" <> '' then
            ItemNo := InQty_PT."Item No. 2"
        else
            ItemNo := InQty_PT."Item No.";

        Col_L := ItemNo + ' ' + InQty_PT.Colour;

        // Beschreibungen erstellen
        InQty_PT.CalcFields("From-Location Name", "To-Location Name", "Item Description", "Colour Description");

        if FromLoc_P then begin
            Des_L[1] := From_Lbl + ' ' + InQty_PT."From-Location Code" + ' ' + InQty_PT."From-Location Name";
            Des_L[2] := To_Lbl + ' ' + InQty_PT."To-Location Code" + ' ' + InQty_PT."To-Location Name";
        end else begin
            Des_L[2] := From_Lbl + ' ' + InQty_PT."From-Location Code" + ' ' + InQty_PT."From-Location Name";
            Des_L[1] := To_Lbl + ' ' + InQty_PT."To-Location Code" + ' ' + InQty_PT."To-Location Name";
        end;

        Des_L[3] := ItemNo + ' ' +
                                InQty_PT."Item Description" + ' - ' +
                                Colour_Lbl + ' ' + InQty_PT.Colour + ' ' +
                                InQty_PT."Colour Description";

        Des_L[4] := ItemNo + ' ' +
                                InQty_PT."Item Description" + ' - ' +
                                Colour_Lbl + ' ' + InQty_PT.Colour + ' ' +
                                InQty_PT."Colour Description" + ' ' +
                                InQty_PT."Size Run" + ' ' +
                                InQty_PT.Size;

        // Codes erstellen
        if FromLoc_P then begin
            Cod_L[1] := InQty_PT."From-Location Code";
            Cod_L[2] := InQty_PT."To-Location Code";
        end else begin
            Cod_L[2] := InQty_PT."From-Location Code";
            Cod_L[1] := InQty_PT."To-Location Code";
        end;

        Cod_L[3] := ItemNo + ' ' + InQty_PT.Colour;
        Cod_L[4] := ItemNo + ' ' + InQty_PT.Colour + ' ' + InQty_PT."Size Run" + ' ' + InQty_PT.Size;

        // Mengen berechnen
        TransQty_L := InQty_PT.Quantity;

        Clear(Inv_L);
        if FromLoc_P then begin
            OutQty_LT.SetCurrentKey("From-Location Code");
            OutQty_LT.SetRange("Document No.", InQty_PT."Document No.");
            OutQty_LT.SetRange("From-Location Code", InQty_PT."From-Location Code");
            OutQty_LT.SetRange("Variant Code", '');

            if not OutQty_LT.IsEmpty() then begin
                OutQty_LT.CalcSums(Inventory);
                Inv_L[1] := OutQty_LT.Inventory;
                /*
                                OutQty_LT.SetRange("Item No.", InQty_PT."Item No.");
                                OutQty_LT.SetRange(Colour, InQty_PT.Colour);
                                OutQty_LT.SetRange("Variant Code", '');
                                if not OutQty_LT.FindFirst() then
                                    Clear(OutQty_LT);

                                Inv_L[2] := OutQty_LT.Inventory;
                */
            end;

            ColToLoc_LT.SetCurrentKey("Item No.", Colour, Sequence);
            ColToLoc_LT.SetRange("Document No.", InQty_PT."Document No.");
            ColToLoc_LT.SetRange("To-Location Code", InQty_PT."To-Location Code");
            ColToLoc_LT.SetRange("Item No.", InQty_PT."Item No.");
            ColToLoc_LT.SetRange("Variant Code", '');
            ColToLoc_LT.CalcSums(Inventory);

            Inv_L[2] := ColToLoc_LT.Inventory;

            ColToLoc_LT.SetRange(Colour, InQty_PT.Colour);

            if not ColToLoc_LT.FindFirst() then
                Clear(ColToLoc_LT);

            Inv_L[3] := ColToLoc_LT.Inventory;

            ColToLoc_LT.SetRange("Variant Code", InQty_PT."Variant Code");

            if not ColToLoc_LT.FindFirst() then
                Clear(ColToLoc_LT);

            Inv_L[4] := ColToLoc_LT.Inventory;
        end else begin
            ColToLoc_LT.SetCurrentKey("To-Location Code");
            ColToLoc_LT.SetRange("Document No.", InQty_PT."Document No.");
            ColToLoc_LT.SetRange("To-Location Code", InQty_PT."To-Location Code");
            ColToLoc_LT.SetRange("Variant Code", '');

            if not ColToLoc_LT.IsEmpty() then begin
                ColToLoc_LT.CalcSums(Inventory);
                Inv_L[1] := ColToLoc_LT.Inventory;

                ColToLoc_LT.SetRange("Item No.", InQty_PT."Item No.");
                ColToLoc_LT.SetRange(Colour, InQty_PT.Colour);
                ColToLoc_LT.SetRange("Variant Code", '');

                if not ColToLoc_LT.FindFirst() then
                    Clear(ColToLoc_LT);

                Inv_L[3] := ColToLoc_LT.Inventory;

                ColToLoc_LT.SetRange("Variant Code", InQty_PT."Variant Code");

                if not ColToLoc_LT.FindFirst() then
                    Clear(ColToLoc_LT);

                Inv_L[4] := ColToLoc_LT.Inventory;
            end;

            OutQty_LT.SetCurrentKey("From-Location Code");
            OutQty_LT.SetRange("Document No.", InQty_PT."Document No.");
            OutQty_LT.SetRange("From-Location Code", InQty_PT."From-Location Code");
            OutQty_LT.SetRange("Item No.", InQty_PT."Item No.");
            OutQty_LT.SetRange(Colour, InQty_PT.Colour);
            OutQty_LT.SetRange("Variant Code", '');

            if not OutQty_LT.FindFirst() then
                Clear(OutQty_LT);

            Inv_L[2] := OutQty_LT.Inventory;
        end;

        // Zeilen schreiben
        InsEntryEx(Rec.Grouping::"Item Size", InQty_PT, Cod_L[4], Des_L[4], Loc1_L, Loc2_L, Col_L, Inv_L[4], TransQty_L, FromLoc_P, InQty_PT."Size Run", InQty_PT.Size);
        InsEntryEx(Rec.Grouping::"Item Colour", InQty_PT, Cod_L[3], Des_L[3], Loc1_L, Loc2_L, Col_L, Inv_L[3], TransQty_L, FromLoc_P, '', '');
        InsEntryEx(Rec.Grouping::"Location 2", InQty_PT, Cod_L[2], Des_L[2], Loc1_L, Loc2_L, '', Inv_L[2], TransQty_L, FromLoc_P, '', '');
        InsEntryEx(Rec.Grouping::"Location 1", InQty_PT, Cod_L[1], Des_L[1], Loc1_L, '', '', Inv_L[1], TransQty_L, FromLoc_P, '', '');
    end;

    [Obsolete('Replaced by InsEntryEx', '21.4')]
    procedure InsEntry(Grouping_P: Enum "BET FN Rest. Stat. Grouping"; InQty_PT: Record "BET FN Restacking Inbound"; Code_P: Code[50]; Description_P: Text; Loc1_P: Code[10]; Loc2_P: Code[10]; Col_P: Code[21]; Inv_P: Decimal; TransQty_P: Decimal; FromLoc_P: Boolean)
    var
        LocCount_L: Integer;
    begin
        if not Rec.Get(InQty_PT."Document No.", Loc1_P, Loc2_P, Col_P) then begin
            Rec.Init();
            Rec.Validate(Grouping, Grouping_P);
            Rec."Document No." := InQty_PT."Document No.";
            Rec."Location Code 1" := Loc1_P;
            Rec."Location Code 2" := Loc2_P;
            Rec."Item Colour" := Col_P;
            Rec.Code := Code_P;
            Rec.Description := Description_P;
            Rec."From-Location Code" := InQty_PT."From-Location Code";
            Rec."To-Location Code" := InQty_PT."To-Location Code";
            Rec."Item No." := InQty_PT."Item No.";
            Rec.Colour := InQty_PT.Colour;
            Rec."Inventory old" := Inv_P;

            if FromLoc_P and (Grouping_P = Grouping_P::"Location 1") then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc1_P);
            if (FromLoc_P = false) and (Grouping_P = Grouping_P::"Location 2") then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc2_P);

            Rec."No. of To-Locations" := LocCount_L;

            Rec.Validate(Quantity, TransQty_P);
            Rec.Insert();
        end else begin
            Rec.Validate(Quantity, Rec.Quantity + TransQty_P);
            Rec.Modify();
        end;
    end;

    local procedure InsEntryEx(Grouping_P: Enum "BET FN Rest. Stat. Grouping"; InQty_PT: Record "BET FN Restacking Inbound";
                                               Code_P: Code[80];
                                               Description_P: Text;
                                               Loc1_P: Code[10];
                                               Loc2_P: Code[10];
                                               Col_P: Code[56];
                                               Inv_P: Decimal;
                                               TransQty_P: Decimal;
                                               FromLoc_P: Boolean;
                                               SizeRun_P: Code[10];
                                               Size_P: Code[10])
    var
        LocCount_L: Integer;
    begin
        if not Rec.Get(InQty_PT."Document No.", Loc1_P, Loc2_P, Col_P, SizeRun_P, Size_P) then begin
            Rec.Init();
            Rec.Validate(Grouping, Grouping_P);
            Rec."Document No." := InQty_PT."Document No.";
            Rec."Location Code 1" := Loc1_P;
            Rec."Location Code 2" := Loc2_P;
            Rec."Item Colour" := CopyStr(Col_P, 0, MaxStrLen(Rec."Item Colour"));
            Rec.Code := CopyStr(Code_P, 0, MaxStrLen(Rec.Code));
            Rec.Description := CopyStr(Description_P, 0, MaxStrLen(Rec.Description));
            Rec."From-Location Code" := InQty_PT."From-Location Code";
            Rec."To-Location Code" := InQty_PT."To-Location Code";
            Rec."Item No." := InQty_PT."Item No.";
            Rec.Colour := InQty_PT.Colour;
            Rec."Inventory old" := Inv_P;
            Rec."Size Run" := SizeRun_P;
            Rec.Size := Size_P;

            if FromLoc_P and (Grouping_P = Grouping_P::"Location 1") then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc1_P);
            if (FromLoc_P = false) and (Grouping_P = Grouping_P::"Location 2") then
                LocCount_L := CalcToLocationCount(InQty_PT."Document No.", Loc2_P);

            Rec."No. of To-Locations" := LocCount_L;

            Rec.Validate(Quantity, TransQty_P);
            Rec.Insert();
        end else begin
            Rec.Validate(Quantity, Rec.Quantity + TransQty_P);
            Rec.Modify();
        end;
    end;

    procedure EditQty()
    var
        InQty_LT: Record "BET FN Restacking Inbound";
    begin
        InQty_LT.SetRange("Document No.", Rec."Document No.");
        case Rec.Grouping of
            Rec.Grouping::"Location 1":
                if Rec."Location Code 1" = Rec."From-Location Code" then
                    InQty_LT.SetRange("From-Location Code", Rec."Location Code 1")
                else
                    InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
            Rec.Grouping::"Location 2":
                begin
                    if Rec."Location Code 1" = Rec."From-Location Code" then
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 1")
                    else
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
                    InQty_LT.SetRange("Item No.", Rec."Item No.");
                    InQty_LT.SetRange(Colour, Rec.Colour);
                end;
            Rec.Grouping::"Item Colour":
                begin
                    if Rec."Location Code 1" = Rec."From-Location Code" then begin
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 1");
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 2");
                    end else begin
                        InQty_LT.SetRange("From-Location Code", Rec."Location Code 2");
                        InQty_LT.SetRange("To-Location Code", Rec."Location Code 1");
                    end;
                    InQty_LT.SetRange("Item No.", Rec."Item No.");
                    InQty_LT.SetRange(Colour, Rec.Colour);
                end;
        end;
        Page.Run(Page::"BET FN Restacking edit Inbound", InQty_LT);
    end;

    procedure CalcToLocationCount(DocNo_P: Code[20]; FromLocationCode_P: Code[10]) return: Integer
    var
        RestackToLocCount_LQ: Query "BET FN Restack. To Loc. Count";
    begin
        RestackToLocCount_LQ.SetRange(DocNo_Filter, DocNo_P);
        RestackToLocCount_LQ.SetRange(FromLoc_Filter, FromLocationCode_P);
        RestackToLocCount_LQ.Open();
        if RestackToLocCount_LQ.Read() then
            return += 1;
        RestackToLocCount_LQ.Close();
    end;
}

