<template>
  <div :class="['panda', `panda--${mood}`]" :style="{ transform: `scale(${size / 200})` }">
    <div class="panda__ear panda__ear--left"></div>
    <div class="panda__ear panda__ear--right"></div>
    <div class="panda__head">
      <div class="panda__eye-patch panda__eye-patch--left">
        <div class="panda__eye panda__eye--left"></div>
      </div>
      <div class="panda__eye-patch panda__eye-patch--right">
        <div class="panda__eye panda__eye--right"></div>
      </div>
      <div class="panda__nose"></div>
      <div class="panda__mouth"></div>
    </div>
    <div class="panda__body">
      <div class="panda__arm panda__arm--left"></div>
      <div class="panda__arm panda__arm--right"></div>
      <div class="panda__leg panda__leg--left"></div>
      <div class="panda__leg panda__leg--right"></div>
    </div>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  mood: 'idle' | 'bounce' | 'tilt' | 'wave'
  size?: number
}>()
</script>

<style scoped>
.panda {
  position: relative;
  width: 200px;
  height: 260px;
  display: inline-block;
}

.panda__head {
  position: absolute;
  top: 30px;
  left: 25px;
  width: 150px;
  height: 140px;
  background: #FFFFFF;
  border-radius: 50%;
  border: 3px solid #333;
}

.panda__ear {
  position: absolute;
  width: 50px;
  height: 50px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 5px;
}
.panda__ear--left { left: 35px; }
.panda__ear--right { left: 115px; }

.panda__eye-patch {
  position: absolute;
  width: 40px;
  height: 44px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 55px;
}
.panda__eye-patch--left { left: 45px; transform: rotate(-15deg); }
.panda__eye-patch--right { left: 115px; transform: rotate(15deg); }

.panda__eye {
  position: absolute;
  width: 14px;
  height: 16px;
  background: #FFFFFF;
  border-radius: 50%;
  top: 12px;
  left: 13px;
}
.panda__eye::after {
  content: '';
  position: absolute;
  width: 8px;
  height: 9px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 3px;
  left: 3px;
}

.panda__nose {
  position: absolute;
  width: 18px;
  height: 12px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 90px;
  left: 91px;
}

.panda__mouth {
  position: absolute;
  width: 30px;
  height: 15px;
  border-bottom: 2px solid #333;
  border-radius: 0 0 50% 50%;
  top: 100px;
  left: 85px;
}

.panda__body {
  position: absolute;
  top: 160px;
  left: 50px;
  width: 100px;
  height: 80px;
  background: #FFFFFF;
  border-radius: 50%;
  border: 3px solid #333;
}

.panda__arm {
  position: absolute;
  width: 28px;
  height: 50px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 5px;
}
.panda__arm--left { left: -15px; }
.panda__arm--right { left: 87px; }

.panda__leg {
  position: absolute;
  width: 32px;
  height: 40px;
  background: #1a1a1a;
  border-radius: 50%;
  top: 55px;
}
.panda__leg--left { left: 5px; }
.panda__leg--right { left: 63px; }

@keyframes bounce {
  0%, 100% { transform: translateY(0); }
  30% { transform: translateY(-20px); }
  50% { transform: translateY(0); }
  70% { transform: translateY(-10px); }
}

@keyframes tilt {
  0%, 100% { transform: rotate(0deg); }
  25% { transform: rotate(-10deg); }
  75% { transform: rotate(10deg); }
}

@keyframes waveArm {
  0%, 100% { transform: rotate(0deg); }
  50% { transform: rotate(-30deg); }
}

@keyframes idleBreath {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.03); }
}

.panda--idle {
  animation: idleBreath 3s ease-in-out infinite;
}

.panda--bounce {
  animation: bounce 0.6s ease-in-out 3;
}

.panda--tilt .panda__head {
  animation: tilt 0.5s ease-in-out 2;
  transform-origin: center 100px;
}

.panda--wave .panda__arm--left {
  animation: waveArm 0.4s ease-in-out 3;
  transform-origin: top center;
}
</style>
