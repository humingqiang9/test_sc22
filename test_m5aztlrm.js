const assert = require('assert');
const add = require('./add');

describe('Add Function', function() {
  describe('#add()', function() {
    it('should return 5 when adding 2 and 3', function() {
      assert.equal(add(2, 3), 5);
    });

    it('should return 0 when adding 0 and 0', function() {
      assert.equal(add(0, 0), 0);
    });

    it('should return -1 when adding -3 and 2', function() {
      assert.equal(add(-3, 2), -1);
    });

    it('should return a number when adding two numbers', function() {
      assert(typeof add(1, 1) === 'number');
    });
  });
});