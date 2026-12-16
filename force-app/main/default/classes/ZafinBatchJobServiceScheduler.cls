public with sharing class ZafinBatchJobServiceScheduler implements Schedulable {

    // US2146699: runs the PromoX RADS check (ZafinBatchJobService).
    // Schedule it at 3 PM and 7 PM Eastern, Monday to Friday.
    // The batch itself skips weekends and holidays (Default Business Hours).
    public static final Integer BATCH_SIZE = 10;

    public void execute(SchedulableContext context) {
        Database.executeBatch(new ZafinBatchJobService(), BATCH_SIZE);
    }
}
