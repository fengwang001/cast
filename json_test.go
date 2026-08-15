package cast

import (
	"encoding/json"
	"testing"
	"github.com/stretchr/testify/assert"
)

func TestJsonNumberConversion(t *testing.T) {
	var jn json.Number
	_ = json.Unmarshal([]byte("8"), &jn)

	v, err := ToIntE(jn)
	assert.NoError(t, err)
	assert.Equal(t, 8, v)

	v64, err := ToInt64E(jn)
	assert.NoError(t, err)
	assert.Equal(t, int64(8), v64)

	vf, err := ToFloat64E(jn)
	assert.NoError(t, err)
	assert.Equal(t, float64(8), vf)
}
