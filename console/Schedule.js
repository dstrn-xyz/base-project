export default function schedule(scheduler) {
  // file based command
  scheduler.command('ExampleCommand').everyFiveMinutes();

  /* inline function task
  scheduler.command(async () => {
    console.log('inline task running at', new Date().toISOString());
    // example error handling: simulate possible error
    if (Math.random() < 0.5) throw new Error('random failure');
  }).everyMinute();
  */
}