/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
codeunit 5407710 "BET FN Job Queue Ent Ckpt Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
    ObsoleteTag = '22.5';


    //  MDM module does not exist for BE-terna Fashion 15.00
    procedure CalculateCockpitList(var JobQueueEntryCockpit_PT: Record "BET FN Job Queue Entry Cockpit"; GUIDFilter_P: Text)
    var
    // JobQueueEntry_LT: Record "Job Queue Entry";
    // JobQueueEntryForChangeCompany_LT: Record "Job Queue Entry";
    // Company_LT: Record Company;
    // MasterDataMgt_LC: Codeunit "Master Data Mgt.";
    begin


        // JobQueueEntryCockpit_PT.Reset();
        // JobQueueEntryCockpit_PT.DeleteAll();

        // JobQueueEntry_LT.Reset();
        // JobQueueEntry_LT.ChangeCompany(MasterDataMgt_LC.GetMasterDataCompany);
        // JobQueueEntry_LT.SetFilter(ID, GUIDFilter_P);
        // if JobQueueEntry_LT.FindSet() then begin
        //     repeat
        //         CreateLine(JobQueueEntryCockpit_PT, JobQueueEntry_LT, '', 0);
        //         Company_LT.Reset();
        //         if Company_LT.FindSet(true) then begin
        //             repeat
        //                 if CheckIfRelationExist(Database::"Job Queue Entry", Company_LT.Name) or
        //                    (Company_LT.Name = MasterDataMgt_LC.GetMasterDataCompany)
        //                 then begin
        //                     JobQueueEntryForChangeCompany_LT.Reset();
        //                     JobQueueEntryForChangeCompany_LT.ChangeCompany(Company_LT.Name);
        //                     JobQueueEntryForChangeCompany_LT.SetRange(ID, JobQueueEntry_LT.ID);
        //                     if JobQueueEntryForChangeCompany_LT.FindSet(true) then
        //                         CreateLine(JobQueueEntryCockpit_PT, JobQueueEntryForChangeCompany_LT, Company_LT.Name, 1);
        //                 end;
        //             until Company_LT.Next() = 0;
        //         end;

        //     until JobQueueEntry_LT.Next() = 0;
        // end;

        // if JobQueueEntryCockpit_PT.FindFirst() then;
    end;

    procedure StartSetStatus(var JobQueueEntryCockpit_PT: Record "BET FN Job Queue Entry Cockpit"; var JobQueueEntryCockpitFilter_PT: Record "BET FN Job Queue Entry Cockpit"; NewStatus: Option Ready,"In Process",Error,"On Hold",Finished; GUIDFilter_P: Text)
    var
        JobQueueEntryCockpitMgt_LC: Codeunit "BET FN Job Queue Ent Ckpt Mgt";
    begin
        // JobQueueEntryCockpit_PT.Reset();
        if JobQueueEntryCockpit_PT.FindSet() then
            repeat
                SetStatus(JobQueueEntryCockpit_PT, NewStatus);
            until JobQueueEntryCockpit_PT.Next() = 0;

        Clear(JobQueueEntryCockpitMgt_LC);
        JobQueueEntryCockpitMgt_LC.CalculateCockpitList(JobQueueEntryCockpit_PT, GUIDFilter_P);
        JobQueueEntryCockpit_PT.CopyFilters(JobQueueEntryCockpitFilter_PT);
    end;

    procedure SetStatus(var JobQueueEntryCockpit_PT: Record "BET FN Job Queue Entry Cockpit"; NewStatus: Option Ready,"In Process",Error,"On Hold",Finished)
    var
        JobQueueEntry_LT: Record "Job Queue Entry";
    begin
        if JobQueueEntryCockpit_PT.Indentation = 0 then
            exit;

        JobQueueEntry_LT.Reset();
        JobQueueEntry_LT.ChangeCompany(JobQueueEntryCockpit_PT.Company);
        JobQueueEntry_LT.ReadIsolation := JobQueueEntry_LT.ReadIsolation::UpdLock;
        JobQueueEntry_LT.Get(JobQueueEntryCockpit_PT.ID);

        JobQueueEntry_LT."User Session Started" := 0DT;
        JobQueueEntry_LT."User Service Instance ID" := 0;
        JobQueueEntry_LT."User Session ID" := 0;

        SetStatusValue(JobQueueEntry_LT, NewStatus);
        JobQueueEntry_LT.Modify();

    end;

    local procedure SetStatusValue(var JobQueueEntry_PT: Record "Job Queue Entry"; NewStatus: Option Ready,"In Process",Error,"On Hold",Finished)
    var
        JobQueueDispatcher: Codeunit "Job Queue Dispatcher";
    begin
        if (JobQueueEntry_PT.Status <> JobQueueEntry_PT.Status::Ready) and (NewStatus = JobQueueEntry_PT.Status::Ready) then begin
            JobQueueEntry_PT."Last Ready State" := CurrentDateTime();
            JobQueueEntry_PT."Earliest Start Date/Time" := JobQueueDispatcher.CalcInitialRunTime(JobQueueEntry_PT, CurrentDateTime());
        end;

        JobQueueEntry_PT.Status := NewStatus;
    end;

    //  MDM module does not exist for BE-terna Fashion 15.00
    procedure CheckIfRelationExist(TableID_P: Integer; ToCompanyName_P: Text): Boolean
    var
    // MasterDataRelationHead_LT: Record "Master Data Relation Head";
    // MasterDataMgt_LC: Codeunit "Master Data Mgt.";
    begin
        exit(false);
        // // Prüfen, ob für eine Tabellen-ID zum Stammdatenmandant eine Relation existiert
        // MasterDataRelationHead_LT.Reset();
        // MasterDataRelationHead_LT.ChangeCompany(MasterDataMgt_LC.GetMasterDataCompany);
        // MasterDataRelationHead_LT.SetRange(Company, ToCompanyName_P);      // Filterung der Relation in den Zielmandanten
        // MasterDataRelationHead_LT.SetRange("Table No.", TableID_P);
        // exit(not MasterDataRelationHead_LT.IsEmpty());
    end;
}

