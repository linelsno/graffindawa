namespace missy.missy;

page 80002 SUPPLIERROLECENTER
{
    ApplicationArea = All;
    Caption = 'SUPPLIERROLECENTER';
    PageType = RoleCenter;
    SourceTable = SUPPLIER;
    
    layout
    {
        area(RoleCenter)
        {
            
        }
    
    }

    actions{
        area(Sections){
            group(SUPPLIER){
                action(SUPPLIERLIST){
                    Caption = 'SUPPLIERLIST';
                    RunObject = page SUPPLIERLIST;
                }
                group(COUNTIES){
                action(CountiesPg){
                    Caption = 'CountiesPg';
                    RunObject = page CountiesPg;
                    }
            
            }
        }
    }
}

}