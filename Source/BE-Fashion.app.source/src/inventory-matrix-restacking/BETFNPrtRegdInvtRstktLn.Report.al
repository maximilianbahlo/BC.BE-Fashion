/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
report 5407803 "BET FN Prt Regd Invt Rstkt Ln"
{
    // beterna CLI 03.11.17 Objekt aus Schortmann-DB übernommen und angepasst
    // beterna CLI 27.03.18 benutzerdefinierter Code im RDLC angepasst

    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintRegInvRestLine.rdlc';

    Caption = 'Print Reg. Inv. Rest. Line';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Reg. Inv. Restacking Lines"; "BET FN Regd Invt Rstkg Lns")
        {
            DataItemTableView = SORTING("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
            RequestFilterFields = "Registration No.", "Registration Date";
            column(ReportName_RegInvRestackingLines; Text003Lbl)
            {
            }
            column(Companyname_RegInvRestackingLines; CompanyName())
            {
            }
            column(Date_RegInvRestackingLines; Format(Today(), 0, 4))
            {
            }
            column(Continued_RegInvRestackingLines; ContinueLbl)
            {
            }
            column(FromLocation_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."From Location")
            {
            }
            column(FromLocationName_RegInvRestackingLines; FromLocation_GT.Name)
            {
            }
            column(ToLocation_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."To Location")
            {
            }
            column(ToLocationName_RegInvRestackingLines; ToLocation_GT.Name)
            {
            }
            column(ItemNo_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item No.")
            {
            }
            column(ItemDescription_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item Description")
            {
            }
            column(IdentNo_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Ident No.")
            {
            }
            column(Brand_RegInvRestackingLines; Brand_G)
            {
            }
            column(ItemCategoryCode_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item Category Code")
            {
            }
            column(Colour_RegInvRestackingLines; StrSubstNo('%1 %2', Colour, "Colour Text"))
            {
            }
            column(UnitPrice_RegInvRestackingLines; UnitPrice_G)
            {
            }
            column(SizeRun_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Size Run")
            {
            }
            column(Size_RegInvRestackingLines; "Reg. Inv. Restacking Lines".Size)
            {
            }
            column(Quantity_RegInvRestackingLines; "Reg. Inv. Restacking Lines".Quantity)
            {
            }

            trigger OnAfterGetRecord()
            var
                RegInvRestackingLine_LT: Record "BET FN Regd Invt Rstkg Lns";
                RestackingLine_LT: Record "BET FN Regd Invt Rstkg Lns";
                Item_LT: Record Item;
                ItemCategory_LT: Record "Item Category";
                Brand_LT: Record "BET FN Brand";
                IdentCard_LT: Record "BET FN Identification Card";
            begin
                IsGroupChange_G := false;
                UnitPrice_G := 0;
                if LastFromLocationCode_G <> "From Location" then begin
                    IsGroupChange_G := true;
                    LastFromLocationCode_G := "From Location";
                    if LastToLocationCode_G <> "To Location" then
                        LastToLocationCode_G := "To Location";
                end else
                    if LastToLocationCode_G <> "To Location" then begin
                        IsGroupChange_G := true;
                        LastToLocationCode_G := "To Location";
                    end;

                if LastRegistrationNo_G <> "Registration No." then begin
                    IsGroupChange_G := true;
                    LastRegistrationNo_G := "Registration No.";
                end;

                if IsGroupChange_G then begin
                    FromLocation_GT.Get("From Location");
                    ToLocation_GT.Get("To Location");
                end;

                RegInvRestackingLine_LT.Copy("Reg. Inv. Restacking Lines");
                IsLastRecord_G := RegInvRestackingLine_LT.Next() = 0;

                ItemCatDescription_G := '';
                if ItemCategory_LT.Get("Item Category Code") then
                    ItemCatDescription_G := ItemCategory_LT.Description;

                Brand_G := '';
                if Item_LT.Get("Item No.") then
                    if Brand_LT.Get(Item_LT."BET FN Brand") then
                        Brand_G := Brand_LT.Code;

                if not CurrReport.Preview() then begin
                    RestackingLine_LT.Reset();
                    if RestackingLine_LT.Get("Reg. Inv. Restacking Lines"."Entry No.") then begin
                        RestackingLine_LT."First Printing Date" := Today();
                        RestackingLine_LT."First Printing Time" := Time();
                        RestackingLine_LT.Printed := true;
                        RestackingLine_LT.Modify(true);
                    end;
                end;

                if "Ident No." <> '' then
                    if IdentCard_LT.Get("Ident No.") then
                        UnitPrice_G := IdentCard_LT."Gross Sales Price (LCY)"
                    else
                        if Item_LT.Get("Item No.") then
                            UnitPrice_G := Item_LT."Unit Price"
                        else
                            if Item_LT.Get("Item No.") then
                                UnitPrice_G := Item_LT."Unit Price";

                if Item_GT.Get("Item No.") then;
                if Cloursass_GT.Get("Item No.", Colour) then;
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
        Page_CaptionLbl = 'Page';
        Of_CaptionLbl = 'of';
        FromStore_CaptionLbl = 'from Store:';
        ToStore_CaptionLbl = 'to Store:';
        ItemNo_CaptionLbl = 'Item No.';
        ItemDesc_CaptionLbl = 'Item#Description';
        IdentNo_CaptionLbl = 'Ident No.';
        Brand_CaptionLbl = 'Brand';
        ItemCategory_CaptionLbl = 'Item#Category';
        Colour_CaptionLbl = 'Colour';
        UnitPrice_CaptionLbl = 'Unit Price';
        SizeRun_CaptionLbl = 'Size#Run';
        Size_CaptionLbl = 'Size';
        Quantity_CaptionLbl = 'Quantity';
        Continued_CaptionLbl = 'Continued';
        Total_CaptionLbl = 'Total';
    }

    var
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        Item_GT: Record Item;
        Cloursass_GT: Record "BET FN Colours Assigned";
        IsGroupChange_G: Boolean;
        LastFromLocationCode_G: Code[10];
        LastToLocationCode_G: Code[10];
        LastRegistrationNo_G: Code[20];
        IsLastRecord_G: Boolean;
        ItemCatDescription_G: Text[80];
        Brand_G: Text[30];
        SendAsMail_G: Boolean;
        FromLocation_G: Code[20];
        UnitPrice_G: Decimal;
        ContinueLbl: Label 'Fortsetzung...';
        Text003Lbl: Label 'Umschichtung Absortierliste';

    [Scope('OnPrem')]
    procedure SendAsMail(FromLocation_PT: Code[20]; ToLocation: Code[20])
    // var
    // Mail_LC: Codeunit Mail;
    // File_Name_L: Text[1024];
    // SingelFileName_L: Text[1024];
    // MaxTrials_L: Integer;
    // Time1_L: Time;
    // Time2_L: Time;
    // LF: Char;
    // CR: Char;
    // CompanyInfoLoc: Record "Company Information";
    // CountryLoc: Record "Country/Region";
    // SingelFileNameArch_L: Text[1024];
    begin
        /*
        IF SendAsMail_G then begin
          PDFSetup_LT.GET;
          PDFSetup_LT.TestField("PDF String Print Reg. Restack");
          PDFSetup_LT.TestField("PDF String Create Reg. Restack");
          PDFSetup_LT.TestField("PDF Archive Path");
          PDFSetup_LT.TestField("PDF Max Trial");
          File_Name_L := StrSubstNo(PDFSetup_LT."PDF String Print Reg. Restack",
                                    (FromLocation_GT.Code + USERID),  // + DELCHR(Format(Time()),'=',':')) Wunsch Jarsinski JH 070909
                                    DELCHR(FORMAT(WORKDATE),'=','.'));
          SingelFileName_L := File_Name_L;
          WHILE StrPos(SingelFileName_L,'\') > 0 DO
            SingelFileName_L := COPYSTR(SingelFileName_L,StrPos(SingelFileName_L,'\')+1);
        
          SingelFileNameArch_L := 'Umschichtung_' + FromLocation_GT.Code + USERID + '_'
                                                  + DELCHR(Format(Time()),'=',':') + '_'
                                                  + DELCHR(FORMAT(WORKDATE),'=','.')
                                                  + '.pdf';
          MaxTrials_L := PDFSetup_LT."PDF Max Trial";
          Time1_L := TIME;
          Time2_L := TIME;
        
          WHILE NOT EXISTS(File_Name_L) AND (((Time2_L - Time1_L) / 1000) <= MaxTrials_L) do begin
            Sleep(100);
            Time2_L := TIME;
          end;
        
          IF EXISTS(File_Name_L) then begin
        
            LF := 10;
            CR := 13;
        
            Mail_LC.AddBodyline(Text70099D);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(Text70100D + USERID);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(Text70101D);
            //Mail_LC.AddBodyline(Text70102D);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            CompanyInfoLoc.GET;
            Mail_LC.AddBodyline('       ' + FromLocation_GT.Name +'       (' + FromLocation_GT.Code+')');
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline('       ' + FromLocation_GT.Address);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline('       ' + FromLocation_GT.City + ' ' + FromLocation_GT."Post Code");
            Mail_LC.AddBodyline(FORMAT(CR));
            CountryLoc.Get(CompanyInfoLoc."Country/Region Code");
            Mail_LC.AddBodyline('       ' + CountryLoc.Name);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
           //Mail_LC.AddBodyline(Text70103D);    // Wunsch Jarsinski JH 070909
           // Mail_LC.AddBodyline(Text70104D);
           // Mail_LC.AddBodyline(Text70105D);
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(FORMAT(CR));
            Mail_LC.AddBodyline(Text70106D + '   ' + USERID);
            Mail_LC.AddBodyline(FORMAT(CR));
        
            IF Mail_LC.NewMessage(FromLocation_GT."E-Mail",
                                  '',
                                  Text003,
                                  '',
                                  File_Name_L,
                                  FALSE) THEN        //true
        
              if not File.Rename(File_Name_L,PDFSetup_LT."PDF Archive Path" + SingelFileNameArch_L) then begin    //jh keine Überlappung bei
                                                                                                                  // Archivierung
                File.Erase(File_Name_L);
              end;
          end;
          {
          END ELSE
            if not File.Rename(File_Name_L,PDFSetup_LT."PDF Archive Path" + SingelFileName_L) then begin
              File.Erase(File_Name_L);
            end;
          }
        end;
        */

    end;

    [Scope('OnPrem')]
    procedure SetPDF(IsPDF_P: Boolean; FromLocation_P: Code[20])
    begin
        SendAsMail_G := IsPDF_P;
        FromLocation_G := FromLocation_P;
    end;
}

