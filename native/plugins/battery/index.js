/*
 * copyright 2019-2026 dstrn
 * licensed under the apache license, version 2.0
 * https://www.apache.org/licenses/LICENSE-2.0
 *
 * battery plugin: js reference implementation
 * returns the same contract shape as the native files so a host without a
 * battery source still answers instead of failing
 */

return {
  async getState() {
    return { available: false, level: null, state: 'unknown', scale: 1 };
  },
};
