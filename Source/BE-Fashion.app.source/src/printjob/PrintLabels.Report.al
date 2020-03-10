report 5079340 "Print Labels"
{
    // GW TBL 07.11.13 aus Northland übernommen
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintLabels.rdlc';

    Caption = 'Item Labels';

    dataset
    {
        dataitem("Printjob Entry"; "Printjob Entry")
        {
            CalcFields = "Barcode Picture";
            DataItemTableView = SORTING("Document No.", "Item No.", Printed);
            RequestFilterFields = "Document No.", "Item No.", Printed;
            column(Printjob_Entry_Document_No_; "Document No.")
            {
            }
            column(Printjob_Entry_Entry_No_; "Entry No.")
            {
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(Addr_1__1_; Addr[1] [1])
                {
                }
                column(Addr_1__2_; Addr[1] [2])
                {
                }
                column(Addr_1__3_; Addr[1] [3])
                {
                }
                column(Addr_1__4_; Addr[1] [4])
                {
                }
                column(Addr_1__5_; Addr[1] [5])
                {
                }
                column(Addr_1__6_; Addr[1] [6])
                {
                }
                column(Addr_1__7_; Addr[1] [7])
                {
                }
                column(Addr_1__8_; Addr[1] [8])
                {
                }
                column(Addr_1__9_; Addr[1] [9])
                {
                }
                column(Addr_1__10_; Addr[1] [10])
                {
                }
                column(ColourText; ColourText)
                {
                }
                column(Integer_Number; Number)
                {
                }
                column(Barcode_Picture; "Printjob Entry"."Barcode Picture")
                {
                }
                column(EAN_Code; "Printjob Entry"."EAN-Code")
                {
                }

                trigger OnPreDataItem()
                begin
                    if "Printjob Entry".Quantity = 0 then
                        CurrReport.Break()
                    else
                        Integer.SetRange(Integer.Number, 1, "Printjob Entry".Quantity);
                end;
            }

            trigger OnAfterGetRecord()
            var
                SizeTxt: Label 'Size:';
                EURTxt: Label 'EUR';
            begin
                RecordNo := RecordNo + 1;
                ColumnNo := ColumnNo + 1;
                Clear(Code);
                Clear(Barcode);

                if not ModArt.Get("Printjob Entry"."Item No.") then
                    CurrReport.Skip();


                case "Printjob Entry"."Ident Numbers Type" of
                    "Printjob Entry"."Ident Numbers Type"::EAN:
                        Code := "Printjob Entry"."EAN-Code";
                    "Printjob Entry"."Ident Numbers Type"::"Single Ident":
                        Code := "Printjob Entry"."Serial No.";
                    "Printjob Entry"."Ident Numbers Type"::"Group Ident":
                        Code := "Printjob Entry"."Lot No.";
                end;

                //Barcode
                if Code <> '' then begin
                    Clear(A);
                    ZahlTXT := Format(Code);
                    if StrLen(ZahlTXT) < 13 then begin
                        while StrLen(ZahlTXT) < 12 do
                            ZahlTXT := '0' + ZahlTXT;
                        if Evaluate(tempInt, ZahlTXT) then
                            ZahlTXT := ZahlTXT + Format(StrCheckSum(ZahlTXT, '131313131313'))
                        else
                            ZahlTXT := '0' + ZahlTXT;
                    end;

                    Clear(Barcode);
                    Barcode := CopyStr(ZahlTXT, 1, 1) + '*';
                    FashionBarCodeKey.Get(CopyStr(ZahlTXT, 1, 1));
                    A[2] := FashionBarCodeKey."Field 2";
                    A[3] := FashionBarCodeKey."Field 3";
                    A[4] := FashionBarCodeKey."Field 4";
                    A[5] := FashionBarCodeKey."Field 5";
                    A[6] := FashionBarCodeKey."Field 6";
                    A[7] := FashionBarCodeKey."Field 7";

                    for j := 2 to 13 do begin
                        if j = 8 then                             //Trennzeichen
                            Barcode := Barcode + '#';
                        if Evaluate(Zahl, CopyStr(ZahlTXT, j, 1)) then
                            Barcode := Barcode + CalculateCode(Zahl)
                        else
                            Barcode := Barcode + '0';
                    end;

                    Barcode := Barcode + '*';
                end;

                ColoursAssigned.Reset();
                Clear(ColourText);
                if ColoursAssigned.Get("Item No.", Colour) then
                    ColourText := ColoursAssigned."Colour Description";
                if ColourText = '' then
                    ColourText := Colour;

                Addr[ColumnNo] [1] := CompanyInformation_GT.Name;
                Addr[ColumnNo] [2] := '';
                Addr[ColumnNo] [3] := CopyStr(DelChr(ModArt.Description + ' ' + ColourText, '>', ' '), 1, 35);
                Addr[ColumnNo] [4] := Format("Item No.");
                Addr[ColumnNo] [5] := SizeTxt;         //"Größe"
                Addr[ColumnNo] [6] := Barcode;
                Addr[ColumnNo] [7] := EURTxt;         //EUR
                if PrintPrices then
                    Addr[ColumnNo] [8] := Format("Label Price", 0, '<precision,2:2><integer><sign><decimals>')
                else
                    Addr[ColumnNo] [8] := '';
                Addr[ColumnNo] [9] := "Printjob Entry".Size;
                Addr[ColumnNo] [10] := Format(Colour);
                //COMPRESSARRAY(Addr[ColumnNo]);

                if RecordNo = NoOfRecords then begin
                    for i := ColumnNo + 1 to NoOfColumns do
                        Clear(Addr[i]);
                    ColumnNo := 0;
                end else
                    if ColumnNo = NoOfColumns then
                        ColumnNo := 0;
            end;

            trigger OnPreDataItem()
            begin
                NoOfRecords := Count();
                NoOfColumns := 1;

                CompanyInformation_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Print Prices"; PrintPrices)
                    {
                        Caption = 'Print price';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            PrintPrices := true;
        end;
    }

    labels
    {
    }

    var
        ModArt: Record Item;
        ColoursAssigned: Record "Colours Assigned";
        FashionBarCodeKey: Record "Fashion Bar Code Key EAN";
        CompanyInformation_GT: Record "Company Information";
        "Code": Code[20];
        A: array[20] of Text[1];
        Addr: array[1, 10] of Text[250];
        Barcode: Text[30];
        ColourText: Text[50];
        ZahlTXT: Text[30];
        ColumnNo: Integer;
        i: Integer;
        j: Integer;
        NoOfColumns: Integer;
        NoOfRecords: Integer;
        RecordNo: Integer;
        tempInt: Integer;
        Zahl: Integer;
        PrintPrices: Boolean;
    
    [Scope('OnPrem')]
    procedure CalculateCode(Wert: Integer): Text[1]
    var
        FashionBarCodeKeyLoc: Record "Fashion Bar Code Key EAN";
    begin
        //@BerechneCode(Wert : Integer) : Text[1]

        FashionBarCodeKeyLoc.Reset();
        FashionBarCodeKeyLoc.Get(Format(Wert));
        case A[j] of
            'A':
                exit(FashionBarCodeKeyLoc."Field A");
            'B':
                exit(FashionBarCodeKeyLoc."Field B")
            else
                exit(FashionBarCodeKeyLoc."Field C");
        end;
    end;
}

