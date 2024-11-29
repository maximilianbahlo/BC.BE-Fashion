/// <summary>
/// [required-components]
/// Modules: 
/// </summary>
table 5138710 "BET FN Required Components"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 09.12.2018 - Feld 15 Product Group Code im Zuge Upgrade auf BC130 gelöscht, Code gelöscht

    Caption = 'Required Components for Manufactoring';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(5; "Unit Cost"; Decimal)
        {
            Caption = 'Direct Unit Cost';
            ToolTip = 'Specifies the Unit Cost.';
        }
        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            ToolTip = 'Specifies the Unit Price.';
        }
        field(7; "Last Direct Cost"; Decimal)
        {
            Caption = 'Last Direct Cost';
            ToolTip = 'Specifies the Last Direct Cost.';
        }
        field(8; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(9; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(10; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Category";
        }
        field(11; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(12; "Size Code"; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run Code"));
        }
        field(13; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category".Code;
        }
        field(15; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(16; "Negative Total"; Boolean)
        {
            Caption = 'Neg. Total';
            ToolTip = 'Specifies the Negative Total.';
        }
        field(17; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(400; "1."; Text[10])
        {
            Caption = '1.';
            ToolTip = 'Specifies the 1.';
        }
        field(401; "2."; Text[10])
        {
            Caption = '2.';
            ToolTip = 'Specifies the 2.';
        }
        field(402; "3."; Text[10])
        {
            Caption = '3.';
            ToolTip = 'Specifies the 3.';
        }
        field(403; "4."; Text[10])
        {
            Caption = '4.';
            ToolTip = 'Specifies the 4.';
        }
        field(404; "5."; Text[10])
        {
            Caption = '5.';
            ToolTip = 'Specifies the 5.';
        }
        field(405; "6."; Text[10])
        {
            Caption = '6.';
            ToolTip = 'Specifies the 6.';
        }
        field(406; "7."; Text[10])
        {
            Caption = '7.';
            ToolTip = 'Specifies the 7.';
        }
        field(407; "8."; Text[10])
        {
            Caption = '8.';
            ToolTip = 'Specifies the 8.';
        }
        field(408; "9."; Text[10])
        {
            Caption = '9.';
            ToolTip = 'Specifies the 9.';
        }
        field(409; "10."; Text[10])
        {
            Caption = '10.';
            ToolTip = 'Specifies the 10.';
        }
        field(410; "11."; Text[10])
        {
            Caption = '11.';
            ToolTip = 'Specifies the 11.';
        }
        field(411; "12."; Text[10])
        {
            Caption = '12.';
            ToolTip = 'Specifies the 12.';
        }
        field(412; "13."; Text[10])
        {
            Caption = '13.';
            ToolTip = 'Specifies the 13.';
        }
        field(413; "14."; Text[10])
        {
            Caption = '14.';
            ToolTip = 'Specifies the 14.';
        }
        field(414; "15."; Text[10])
        {
            Caption = '15.';
            ToolTip = 'Specifies the 15.';
        }
        field(415; "16."; Text[10])
        {
            Caption = '16.';
            ToolTip = 'Specifies the 16.';
        }
        field(416; "17."; Text[10])
        {
            Caption = '17.';
            ToolTip = 'Specifies the 17.';
        }
        field(417; "18."; Text[10])
        {
            Caption = '18.';
            ToolTip = 'Specifies the 18.';
        }
        field(418; "19."; Text[10])
        {
            Caption = '19.';
            ToolTip = 'Specifies the 19.';
        }
        field(419; "20."; Text[10])
        {
            Caption = '20.';
            ToolTip = 'Specifies the 20.';
        }
        field(420; "21."; Text[10])
        {
            Caption = '21.';
            ToolTip = 'Specifies the 21.';
        }
        field(421; "22."; Text[10])
        {
            Caption = '22.';
            ToolTip = 'Specifies the 22.';
        }
        field(422; "23."; Text[10])
        {
            Caption = '23.';
            ToolTip = 'Specifies the 23.';
        }
        field(423; "24."; Text[10])
        {
            Caption = '24.';
            ToolTip = 'Specifies the 24.';
        }
        field(424; "25."; Text[10])
        {
            Caption = '25.';
            ToolTip = 'Specifies the 25.';
        }
        field(425; "26."; Text[10])
        {
            Caption = '26.';
            ToolTip = 'Specifies the 26.';
        }
        field(426; "27."; Text[10])
        {
            Caption = '27.';
            ToolTip = 'Specifies the 27.';
        }
        field(427; "28."; Text[10])
        {
            Caption = '28.';
            ToolTip = 'Specifies the 28.';
        }
        field(428; "29."; Text[10])
        {
            Caption = '29.';
            ToolTip = 'Specifies the 29.';
        }
        field(429; "30."; Text[10])
        {
            Caption = '30.';
            ToolTip = 'Specifies the 30.';
        }
        field(430; "31."; Text[10])
        {
            Caption = '31.';
            ToolTip = 'Specifies the 31.';
        }
        field(431; "32."; Text[10])
        {
            Caption = '32.';
            ToolTip = 'Specifies the 32.';
        }
        field(432; "33."; Text[10])
        {
            Caption = '33.';
            ToolTip = 'Specifies the 33.';
        }
        field(433; "34."; Text[10])
        {
            Caption = '34.';
            ToolTip = 'Specifies the 34.';
        }
        field(434; "35."; Text[10])
        {
            Caption = '35.';
            ToolTip = 'Specifies the 35.';
        }
        field(435; "36."; Text[10])
        {
            Caption = '36.';
            ToolTip = 'Specifies the 36.';
        }
        field(436; "37."; Text[10])
        {
            Caption = '37.';
            ToolTip = 'Specifies the 37.';
        }
        field(437; "38."; Text[10])
        {
            Caption = '38.';
            ToolTip = 'Specifies the 38.';
        }
        field(438; "39."; Text[10])
        {
            Caption = '39.';
            ToolTip = 'Specifies the 39.';
        }
        field(439; "40."; Text[10])
        {
            Caption = '40.';
            ToolTip = 'Specifies the 40.';
        }
        field(440; "41."; Text[10])
        {
            Caption = '41.';
            ToolTip = 'Specifies the 41.';
        }
        field(441; "42."; Text[10])
        {
            Caption = '42.';
            ToolTip = 'Specifies the 42.';
        }
        field(442; "43."; Text[10])
        {
            Caption = '43.';
            ToolTip = 'Specifies the 43.';
        }
        field(443; "44."; Text[10])
        {
            Caption = '44.';
            ToolTip = 'Specifies the 44.';
        }
        field(444; "45."; Text[10])
        {
            Caption = '45.';
            ToolTip = 'Specifies the 45.';
        }
        field(445; "46."; Text[10])
        {
            Caption = '46.';
            ToolTip = 'Specifies the 46.';
        }
        field(446; "47."; Text[10])
        {
            Caption = '47.';
            ToolTip = 'Specifies the 47.';
        }
        field(447; "48."; Text[10])
        {
            Caption = '48.';
            ToolTip = 'Specifies the 48.';
        }
        field(448; "49."; Text[10])
        {
            Caption = '49.';
            ToolTip = 'Specifies the 49.';
        }
        field(449; "50."; Text[10])
        {
            Caption = '50.';
            ToolTip = 'Specifies the 50.';
        }
        field(450; "51."; Text[10])
        {
            Caption = '51.';
            ToolTip = 'Specifies the 51.';
        }
        field(451; "52."; Text[10])
        {
            Caption = '52.';
            ToolTip = 'Specifies the 52.';
        }
        field(452; "53."; Text[10])
        {
            Caption = '53.';
            ToolTip = 'Specifies the 53.';
        }
        field(453; "54."; Text[10])
        {
            Caption = '54.';
            ToolTip = 'Specifies the 54.';
        }
        field(454; "55."; Text[10])
        {
            Caption = '55.';
            ToolTip = 'Specifies the 55.';
        }
        field(455; "56."; Text[10])
        {
            Caption = '56.';
            ToolTip = 'Specifies the 56.';
        }
        field(456; "57."; Text[10])
        {
            Caption = '57.';
            ToolTip = 'Specifies the 57.';
        }
        field(457; "58."; Text[10])
        {
            Caption = '58.';
            ToolTip = 'Specifies the 58.';
        }
        field(458; "59."; Text[10])
        {
            Caption = '59.';
            ToolTip = 'Specifies the 59.';
        }
        field(459; "60."; Text[10])
        {
            Caption = '60.';
            ToolTip = 'Specifies the 60.';
        }
        field(460; "61."; Text[10])
        {
            Caption = '61.';
            ToolTip = 'Specifies the 61.';
        }
        field(461; "62."; Text[10])
        {
            Caption = '62.';
            ToolTip = 'Specifies the 62.';
        }
        field(462; "63."; Text[10])
        {
            Caption = '63.';
            ToolTip = 'Specifies the 63.';
        }
        field(463; "64."; Text[10])
        {
            Caption = '64.';
            ToolTip = 'Specifies the 64.';
        }
        field(464; "65."; Text[10])
        {
            Caption = '65.';
            ToolTip = 'Specifies the 65.';
        }
        field(465; "66."; Text[10])
        {
            Caption = '66.';
            ToolTip = 'Specifies the 66.';
        }
        field(466; "67."; Text[10])
        {
            Caption = '67.';
            ToolTip = 'Specifies the 67.';
        }
        field(467; "68."; Text[10])
        {
            Caption = '68.';
            ToolTip = 'Specifies the 68.';
        }
        field(468; "69."; Text[10])
        {
            Caption = '69.';
            ToolTip = 'Specifies the 69.';
        }
        field(469; "70."; Text[10])
        {
            Caption = '70.';
            ToolTip = 'Specifies the 70.';
        }
        field(470; "71."; Text[10])
        {
            Caption = '71.';
            ToolTip = 'Specifies the 71.';
        }
        field(471; "72."; Text[10])
        {
            Caption = '72.';
            ToolTip = 'Specifies the 72.';
        }
        field(472; "73."; Text[10])
        {
            Caption = '73.';
            ToolTip = 'Specifies the 73.';
        }
        field(473; "74."; Text[10])
        {
            Caption = '74.';
            ToolTip = 'Specifies the 74.';
        }
        field(474; "75."; Text[10])
        {
            Caption = '75.';
            ToolTip = 'Specifies the 75.';
        }
        field(475; "76."; Text[10])
        {
            Caption = '76.';
            ToolTip = 'Specifies the 76.';
        }
        field(476; "77."; Text[10])
        {
            Caption = '77.';
            ToolTip = 'Specifies the 77.';
        }
        field(477; "78."; Text[10])
        {
            Caption = '78.';
            ToolTip = 'Specifies the 78.';
        }
        field(478; "79."; Text[10])
        {
            Caption = '79.';
            ToolTip = 'Specifies the 79.';
        }
        field(479; "80."; Text[10])
        {
            Caption = '80.';
            ToolTip = 'Specifies the 80.';
        }
        field(480; "81."; Text[10])
        {
            Caption = '81.';
            ToolTip = 'Specifies the 81.';
        }
        field(481; "82."; Text[10])
        {
            Caption = '82.';
            ToolTip = 'Specifies the 82.';
        }
        field(482; "83."; Text[10])
        {
            Caption = '83.';
            ToolTip = 'Specifies the 83.';
        }
        field(483; "84."; Text[10])
        {
            Caption = '84.';
            ToolTip = 'Specifies the 84.';
        }
        field(484; "85."; Text[10])
        {
            Caption = '85.';
            ToolTip = 'Specifies the 85.';
        }
        field(485; "86."; Text[10])
        {
            Caption = '86.';
            ToolTip = 'Specifies the 86.';
        }
        field(486; "87."; Text[10])
        {
            Caption = '87.';
            ToolTip = 'Specifies the 87.';
        }
        field(487; "88."; Text[10])
        {
            Caption = '88.';
            ToolTip = 'Specifies the 88.';
        }
        field(488; "89."; Text[10])
        {
            Caption = '89.';
            ToolTip = 'Specifies the 89.';
        }
        field(489; "90."; Text[10])
        {
            Caption = '90.';
            ToolTip = 'Specifies the 90.';
        }
        field(490; "91."; Text[10])
        {
            Caption = '91.';
            ToolTip = 'Specifies the 91.';
        }
        field(491; "92."; Text[10])
        {
            Caption = '92.';
            ToolTip = 'Specifies the 92.';
        }
        field(492; "93."; Text[10])
        {
            Caption = '93.';
            ToolTip = 'Specifies the 93.';
        }
        field(493; "94."; Text[10])
        {
            Caption = '94.';
            ToolTip = 'Specifies the 94.';
        }
        field(494; "95."; Text[10])
        {
            Caption = '95.';
            ToolTip = 'Specifies the 95.';
        }
        field(495; "96."; Text[10])
        {
            Caption = '96.';
            ToolTip = 'Specifies the 96.';
        }
        field(496; "97."; Text[10])
        {
            Caption = '97.';
            ToolTip = 'Specifies the 97.';
        }
        field(497; "98."; Text[10])
        {
            Caption = '98.';
            ToolTip = 'Specifies the 98.';
        }
        field(498; "99."; Text[10])
        {
            Caption = '99.';
            ToolTip = 'Specifies the 99.';
        }
        field(499; "100."; Text[10])
        {
            Caption = '100.';
            ToolTip = 'Specifies the 100.';
        }
        field(500; "101."; Text[10])
        {
            Caption = '101.';
            ToolTip = 'Specifies the 101.';
        }
        field(501; "102."; Text[10])
        {
            Caption = '102.';
            ToolTip = 'Specifies the 102.';
        }
        field(502; "103."; Text[10])
        {
            Caption = '103.';
            ToolTip = 'Specifies the 103.';
        }
        field(503; "104."; Text[10])
        {
            Caption = '104.';
            ToolTip = 'Specifies the 104.';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Vendor No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        NurArtikelInFA_G: Boolean;
        ItemCat_G: Text[30];
        Kreditor_G: Text[30];
        ProductGroup_G: Text[30];

    procedure "BestandsübersichtFüllen"(var "LP_Bestandsübersicht": Record "BET FN Required Components" temporary)
    var
        ColourAssi: Record "BET FN Colours Assigned";
        LT_FashionSetup: Record "BET FN Fashion Setup";
        LT_Item: Record Item;
        ItemVariant: Record "Item Variant";
        Weiter: Boolean;
        Fenster: Dialog;
        a: Integer;
        c: Integer;
        Count1: Integer;
        Count2: Integer;
        "NächsterZähler": Integer;
    begin
        LP_Bestandsübersicht.DeleteAll();
        LT_FashionSetup.Get();
        a := 0;
        c := 0;
        NächsterZähler := 10;
        Fenster.Open('Artikel #1#########  @2@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                     'Farbe   #3#########  @4@@@@@@@@@@@@@@@@@@@@@@@@@');
        LT_Item.Reset();
        if Kreditor_G <> '' then begin
            // beterna CLI 09.12.2018...
            //LT_Item.SetCurrentKey(Ingredient,"Vendor No.","Item Category Code","Product Group Code");
            LT_Item.SetCurrentKey("BET FN Ingredient", "Vendor No.", "Item Category Code");
            // ...beterna CLI 09.12.2018
            LT_Item.SetFilter("Vendor No.", Kreditor_G);
        end else
            // beterna CLI 09.12.2018...
            //LT_Item.SetCurrentKey(Ingredient,"Item Category Code","Product Group Code");
            LT_Item.SetCurrentKey("BET FN Ingredient", "Item Category Code");
        // ...beterna CLI 09.12.2018
        if ItemCat_G <> '' then
            LT_Item.SetFilter("Item Category Code", ItemCat_G);
        // beterna CLI 09.12.2018...
        // if ProductGroup_G <> '' then
        //  LT_Item.SetFilter("Product Group Code",ProductGroup_G);
        // ..beterna CLI 09.12.2018

        LT_Item.SetRange("BET FN Ingredient", true);
        Count1 := LT_Item.Count();
        if LT_Item.Find('-') then
            repeat
                if NurArtikelInFA_G then begin
                    LT_Item.CalcFields("Qty. on Component Lines");
                    if LT_Item."Qty. on Component Lines" <> 0 then
                        Weiter := true
                    else
                        Weiter := false;

                end else
                    Weiter := true;

                if Weiter then begin
                    Fenster.Update(1, LT_Item."No.");
                    a += 1;
                    Fenster.Update(2, Round(a * 9999 / Count1, 1));
                    c := 0;

                    ItemVariant.SetRange("Item No.", LT_Item."No.");
                    Count2 := ItemVariant.Count();
                    if ItemVariant.Find('-') then
                        repeat
                            Fenster.Update(3, ItemVariant."BET FN Colour");
                            c += 1;
                            Fenster.Update(4, Round(c * 9999 / Count2, 1));


                            LP_Bestandsübersicht.Init();
                            LP_Bestandsübersicht."Line No." := NächsterZähler;
                            NächsterZähler += 10;
                            LP_Bestandsübersicht."Item No." := LT_Item."No.";
                            LP_Bestandsübersicht."Variant Code" := ItemVariant.Code;
                            LP_Bestandsübersicht."Colour Code" := ItemVariant."BET FN Colour";
                            LP_Bestandsübersicht."Size Run Code" := ItemVariant."BET FN Size Run";
                            LP_Bestandsübersicht."Size Code" := ItemVariant."BET FN Size";
                            if ColourAssi.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour") then
                                LP_Bestandsübersicht."Colour Description" := ColourAssi."Colour Description";
                            LP_Bestandsübersicht.Description := LT_Item.Description;
                            LP_Bestandsübersicht."Description 2" := LT_Item."Description 2";
                            LP_Bestandsübersicht."Unit Cost" := LT_Item."Unit Cost";
                            LP_Bestandsübersicht."Unit Price" := LT_Item."Unit Price";
                            LP_Bestandsübersicht."Last Direct Cost" := LT_Item."Last Direct Cost";
                            LP_Bestandsübersicht."Vendor No." := LT_Item."Vendor No.";
                            LP_Bestandsübersicht."Vendor Item No. 50" := LT_Item."Vendor Item No.";
                            LP_Bestandsübersicht."Item Category Code" := LT_Item."Item Category Code";
                            //LP_Bestandsübersicht."Product Group Code" := LT_Item."Product Group Code";  // beterna CLI 09.12.2018
                            LP_Bestandsübersicht.Insert();

                            LT_Item.SetRange("Variant Filter", LP_Bestandsübersicht."Variant Code");
                            // akt. Woche - 1 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<-1W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."1." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."2." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."3." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."4." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', Today()));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."5." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."6." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."7." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."8." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 1 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+1W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."9." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."10." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."11." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."12." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 2 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+2W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."13." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."14." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."15." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."16." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 3 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+3W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."17." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."18." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."19." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."20." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 4 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+4W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."21." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."22." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."23." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."24." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 5 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+5W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."25." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."26." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."27." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."28." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 6 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+6W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."29." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."30." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."31." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."32." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 7 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+7W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."33." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."34." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."35." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."36." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 8 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+8W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."37." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."38." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."39." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."40." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 9 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+9W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."41." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."42." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."43." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."44." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 10 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+10W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."45." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."46." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."47." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."48." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 11 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+11W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."49." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."50." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."51." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."52." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 12 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+12W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."53." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."54." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."55." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."56." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 13 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+13W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."57." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."58." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."59." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."60." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 14 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+14W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."61." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."62." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."63." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."64." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 15 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+15W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."65." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."66." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."67." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."68." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 16 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+16W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."69." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."70." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."71." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."72." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 17 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+17W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."73." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."74." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."75." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."76." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 18 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+18W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."77." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."78." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."79." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."80." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 19 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+19W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."81." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."82." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."83." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."84." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 20 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+20W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."85." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."86." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."87." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."88." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 21 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+21W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."89." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."90." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."91." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."92." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 22 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+22W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."93." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."94." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."95." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."96." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 23 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+23W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."97." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."98." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."99." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."100." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;
                            // akt. Woche + 24 Woche
                            LT_Item.SetFilter("Date Filter", '..%1', CalcDate('<CW>', CalcDate('<+24W>', Today())));
                            LT_Item.CalcFields(Inventory, "Qty. on Purch. Order", "Qty. on Prod. Order", "Qty. on Component Lines");
                            if LT_Item.Inventory <> 0 then
                                LP_Bestandsübersicht."101." := Format(LT_Item.Inventory);
                            if LT_Item."Qty. on Purch. Order" <> 0 then
                                LP_Bestandsübersicht."102." := Format(LT_Item."Qty. on Purch. Order");
                            if LT_Item."Qty. on Component Lines" <> 0 then
                                LP_Bestandsübersicht."103." := Format(LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") <> 0 then
                                LP_Bestandsübersicht."104." := Format(LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines");
                            if (LT_Item.Inventory + LT_Item."Qty. on Purch. Order" - LT_Item."Qty. on Component Lines") < 0 then
                                LP_Bestandsübersicht."Negative Total" := true;

                            LP_Bestandsübersicht.Modify();
                        until ItemVariant.Next() = 0;
                end;
            until LT_Item.Next() = 0;
        Fenster.Close();
    end;

    procedure "WerteÜbergabe"(LP_Kreditor: Text[30]; LP_Artikelkategorie: Text[30]; LP_Produktgruppe: Text[30]; LP_NurArtikelInFA: Boolean)
    begin
        Kreditor_G := LP_Kreditor;
        ItemCat_G := LP_Artikelkategorie;
        ProductGroup_G := LP_Produktgruppe;
        NurArtikelInFA_G := LP_NurArtikelInFA;
    end;
}

