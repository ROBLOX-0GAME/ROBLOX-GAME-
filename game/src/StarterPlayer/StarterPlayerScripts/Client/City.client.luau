-- ART-028. Exportación de world_finish.py. Decoración local de la ciudad.
local run = game:GetService("RunService")
-- ART-030. La decoración es local y no cambia la física del servidor.
local catalog = game:GetService("HttpService"):JSONDecode([==[{"palette":{"ink":"102443","ocean":"1B4161","brass":"C57838","gold":"F4BA4C","ivory":"FFF1CC","glow":"8DFBFF","accent":"098D8F","dark":"133B5D","glass":"59D8D5","oak":"7A3B28","berry":"E64F53"},"models":{"crest":[["soft","dark",-7.83,6.12,-6.68,0.56,10.9,0.65,0],["soft","gold",-7.83,1.4,-6.68,0.85,0.28,0.87,0],["soft","gold",-7.83,8.7,-6.68,0.85,0.28,0.87,0],["soft","gold",-7.83,11.3,-6.68,0.85,0.28,0.87,0],["gem","glow",-7.83,11.94,-6.68,0.87,1.49,0.87,0],["soft","accent",-5.72,11.66,-6.55,6.45,0.56,0.88,0],["quill","gold",-5.52,12.15,-6.57,5.86,0.37,0.67,0],["soft","dark",7.83,6.12,-6.68,0.56,10.9,0.65,0],["soft","gold",7.83,1.4,-6.68,0.85,0.28,0.87,0],["soft","gold",7.83,8.7,-6.68,0.85,0.28,0.87,0],["soft","gold",7.83,11.3,-6.68,0.85,0.28,0.87,0],["gem","glow",7.83,11.94,-6.68,0.87,1.49,0.87,0],["soft","accent",5.72,11.66,-6.55,6.45,0.56,0.88,0],["quill","gold",5.52,12.15,-6.57,5.86,0.37,0.67,0],["soft","dark",0,12,-6.41,8,1.36,1,0],["quill","gold",-2.553,14.269,-6.66,3.811,0.692,0.41,-31],["quill","accent",-2.276,13.436,-6.66,3.293,0.692,0.41,-22],["quill","ivory",-1.998,12.604,-6.66,2.775,0.692,0.41,-13],["quill","gold",2.553,14.269,-6.66,3.811,0.692,0.41,31],["quill","accent",2.276,13.436,-6.66,3.293,0.692,0.41,22],["quill","ivory",1.998,12.604,-6.66,2.775,0.692,0.41,13],["gear","gold",0,13.27,-6.97,4.18,4.18,0.28,0],["coin","brass",0,13.27,-7.1,3.386,3.386,0.18,0],["coin","ink",0,13.27,-7.21,3.051,3.051,0.18,0],["gem","glow",0,13.27,-7.37,1.797,2.215,0.32,0]],"counter":[["soft","dark",0,2.49,-4.71,14.12,4.92,0.34,0],["box","ink",0,6.62,-1.69,14.5,4.8,0.27,0],["box","ocean",0,5.17,-3.39,14,0.35,3.37,0],["box","gold",0,0.41,-5.08,14.14,0.115,0.16,0],["box","gold",0,4.58,-5.08,14.14,0.115,0.16,0],["box","gold",0,5.17,-5.08,14.14,0.115,0.16,0],["soft","accent",-4.57,2.51,-4.94,4.41,3.32,0.18,0],["box","gold",-6.71,2.5,-5.11,0.09,4.19,0.13,0],["gem","gold",-3.37,2.52,-5.11,0.52,0.66,0.26,0],["gem","glow",-4.53,2.52,-5.11,0.52,1.22,0.26,0],["gem","gold",-5.69,2.52,-5.11,0.52,0.66,0.26,0],["quill","gold",-4.55,1.42,-5.08,3.61,0.16,0.12,0],["quill","gold",-4.55,3.62,-5.08,3.61,0.16,0.12,0],["soft","accent",4.57,2.51,-4.94,4.41,3.32,0.18,0],["box","gold",6.71,2.5,-5.11,0.09,4.19,0.13,0],["gem","gold",3.37,2.52,-5.11,0.52,0.66,0.26,0],["gem","glow",4.53,2.52,-5.11,0.52,1.22,0.26,0],["gem","gold",5.69,2.52,-5.11,0.52,0.66,0.26,0],["quill","gold",4.55,1.42,-5.08,3.61,0.16,0.12,0],["quill","gold",4.55,3.62,-5.08,3.61,0.16,0.12,0],["gear","gold",0,2.54,-5,4.06,4.06,0.28,0],["coin","brass",0,2.54,-5.13,3.289,3.289,0.18,0],["coin","ink",0,2.54,-5.24,2.964,2.964,0.18,0],["box","ivory",0.0,3.799,-5.36,0.085,0.292,0.08,0],["box","ivory",0.629,3.63,-5.36,0.085,0.292,0.08,-30],["box","ivory",1.09,3.169,-5.36,0.085,0.292,0.08,-60],["box","ivory",1.259,2.54,-5.36,0.085,0.292,0.08,-90],["box","ivory",1.09,1.911,-5.36,0.085,0.292,0.08,-120],["box","ivory",0.629,1.45,-5.36,0.085,0.292,0.08,-150],["box","ivory",0.0,1.281,-5.36,0.085,0.292,0.08,-180],["box","ivory",-0.629,1.45,-5.36,0.085,0.292,0.08,-210],["box","ivory",-1.09,1.911,-5.36,0.085,0.292,0.08,-240],["box","ivory",-1.259,2.54,-5.36,0.085,0.292,0.08,-270],["box","ivory",-1.09,3.169,-5.36,0.085,0.292,0.08,-300],["box","ivory",-0.629,3.63,-5.36,0.085,0.292,0.08,-330],["quill","gold",-0.394,2.845,-5.42,1.299,0.211,0.14,-38],["quill","gold",0.394,2.845,-5.42,1.299,0.211,0.14,38],["gem","glow",0,2.54,-5.48,0.471,0.471,0.27,0]],"shop":[["soft","gold",-4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",-4.38,5.65,-3.36,3.25,0.12,2,0],["coin","gold",-4.61,6.51,-3.18,1.54,1.54,0.3,0],["coin","gold",-4.38,6.75,-3.43,1.54,1.54,0.3,0],["coin","gold",-4.15,6.99,-3.68,1.54,1.54,0.3,0],["coin","brass",-4.15,6.99,-3.61,1.24,1.24,0.18,0],["gem","ivory",-4.15,6.99,-3.8,0.72,0.99,0.2,0],["soft","gold",0.0,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",0.0,5.65,-3.36,3.25,0.12,2,0],["coin","gold",-0.23,6.51,-3.18,1.54,1.54,0.3,0],["coin","gold",0.0,6.75,-3.43,1.54,1.54,0.3,0],["coin","gold",0.23,6.99,-3.68,1.54,1.54,0.3,0],["coin","brass",0.23,6.99,-3.61,1.24,1.24,0.18,0],["gem","ivory",0.23,6.99,-3.8,0.72,0.99,0.2,0],["soft","gold",4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",4.38,5.65,-3.36,3.25,0.12,2,0],["coin","gold",4.15,6.51,-3.18,1.54,1.54,0.3,0],["coin","gold",4.38,6.75,-3.43,1.54,1.54,0.3,0],["coin","gold",4.61,6.99,-3.68,1.54,1.54,0.3,0],["coin","brass",4.61,6.99,-3.61,1.24,1.24,0.18,0],["gem","ivory",4.61,6.99,-3.8,0.72,0.99,0.2,0]],"carry":[["soft","gold",-4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",-4.38,5.65,-3.36,3.25,0.12,2,0],["ring","gold",-4.38,7.65,-3.28,1,1,0.3,0],["r","berry",-4.38,6.76,-3.37,2.14,2.04,1.4,0],["soft","dark",-4.38,6.38,-4.09,1.7,0.84,0.25,0],["soft","gold",-4.38,6.9,-4.21,1.75,0.1,0.08,0],["gem","ivory",-4.38,6.9,-4.3,0.36,0.49,0.12,0],["soft","gold",0.0,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",0.0,5.65,-3.36,3.25,0.12,2,0],["ring","gold",0.0,7.65,-3.28,1,1,0.3,0],["r","accent",0.0,6.76,-3.37,2.14,2.04,1.4,0],["soft","dark",0.0,6.38,-4.09,1.7,0.84,0.25,0],["soft","gold",0.0,6.9,-4.21,1.75,0.1,0.08,0],["gem","ivory",0.0,6.9,-4.3,0.36,0.49,0.12,0],["soft","gold",4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",4.38,5.65,-3.36,3.25,0.12,2,0],["ring","gold",4.38,7.65,-3.28,1,1,0.3,0],["r","oak",4.38,6.76,-3.37,2.14,2.04,1.4,0],["soft","dark",4.38,6.38,-4.09,1.7,0.84,0.25,0],["soft","gold",4.38,6.9,-4.21,1.75,0.1,0.08,0],["gem","ivory",4.38,6.9,-4.3,0.36,0.49,0.12,0]],"robux":[["soft","gold",-4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",-4.38,5.65,-3.36,3.25,0.12,2,0],["gear","gold",-4.38,6.92,-3,2.6,2.6,0.22,-15],["coin","ink",-4.38,6.92,-3.16,1.96,1.96,0.18,0],["gem","glass",-4.38,6.92,-3.63,1.5,1.98,1.04,0],["quill","ivory",-4.59,7.32,-4.06,0.56,0.13,0.08,55],["soft","gold",0.0,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",0.0,5.65,-3.36,3.25,0.12,2,0],["gear","gold",0.0,6.92,-3,2.6,2.6,0.22,0],["coin","ink",0.0,6.92,-3.16,1.96,1.96,0.18,0],["gem","glass",0.0,6.92,-3.63,1.5,1.98,1.04,0],["quill","ivory",-0.21,7.32,-4.06,0.56,0.13,0.08,55],["soft","gold",4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",4.38,5.65,-3.36,3.25,0.12,2,0],["gear","gold",4.38,6.92,-3,2.6,2.6,0.22,15],["coin","ink",4.38,6.92,-3.16,1.96,1.96,0.18,0],["gem","glass",4.38,6.92,-3.63,1.5,1.98,1.04,0],["quill","ivory",4.17,7.32,-4.06,0.56,0.13,0.08,55]],"boss":[["soft","gold",-4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",-4.38,5.65,-3.36,3.25,0.12,2,0],["ring","gold",-4.38,7.93,-3,0.67,0.69,0.22,0],["gear","gold",-4.38,6.8,-3.6,2.57,2.57,0.28,0],["coin","brass",-4.38,6.8,-3.73,2.082,2.082,0.18,0],["coin","ink",-4.38,6.8,-3.84,1.876,1.876,0.18,0],["box","ivory",-4.38,7.597,-3.96,0.054,0.185,0.08,0],["box","ivory",-3.982,7.49,-3.96,0.054,0.185,0.08,-30],["box","ivory",-3.69,7.198,-3.96,0.054,0.185,0.08,-60],["box","ivory",-3.583,6.8,-3.96,0.054,0.185,0.08,-90],["box","ivory",-3.69,6.402,-3.96,0.054,0.185,0.08,-120],["box","ivory",-3.982,6.11,-3.96,0.054,0.185,0.08,-150],["box","ivory",-4.38,6.003,-3.96,0.054,0.185,0.08,-180],["box","ivory",-4.778,6.11,-3.96,0.054,0.185,0.08,-210],["box","ivory",-5.07,6.402,-3.96,0.054,0.185,0.08,-240],["box","ivory",-5.177,6.8,-3.96,0.054,0.185,0.08,-270],["box","ivory",-5.07,7.198,-3.96,0.054,0.185,0.08,-300],["box","ivory",-4.778,7.49,-3.96,0.054,0.185,0.08,-330],["quill","gold",-4.629,6.993,-4.02,0.822,0.134,0.14,-38],["quill","gold",-4.131,6.993,-4.02,0.822,0.134,0.14,38],["gem","glow",-4.38,6.8,-4.08,0.298,0.298,0.27,0],["soft","gold",0.0,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",0.0,5.65,-3.36,3.25,0.12,2,0],["ring","gold",0.0,7.93,-3,0.67,0.69,0.22,0],["gear","gold",0.0,6.8,-3.6,2.57,2.57,0.28,0],["coin","brass",0.0,6.8,-3.73,2.082,2.082,0.18,0],["coin","ink",0.0,6.8,-3.84,1.876,1.876,0.18,0],["box","ivory",0.0,7.597,-3.96,0.054,0.185,0.08,0],["box","ivory",0.398,7.49,-3.96,0.054,0.185,0.08,-30],["box","ivory",0.69,7.198,-3.96,0.054,0.185,0.08,-60],["box","ivory",0.797,6.8,-3.96,0.054,0.185,0.08,-90],["box","ivory",0.69,6.402,-3.96,0.054,0.185,0.08,-120],["box","ivory",0.398,6.11,-3.96,0.054,0.185,0.08,-150],["box","ivory",0.0,6.003,-3.96,0.054,0.185,0.08,-180],["box","ivory",-0.398,6.11,-3.96,0.054,0.185,0.08,-210],["box","ivory",-0.69,6.402,-3.96,0.054,0.185,0.08,-240],["box","ivory",-0.797,6.8,-3.96,0.054,0.185,0.08,-270],["box","ivory",-0.69,7.198,-3.96,0.054,0.185,0.08,-300],["box","ivory",-0.398,7.49,-3.96,0.054,0.185,0.08,-330],["quill","gold",-0.249,6.993,-4.02,0.822,0.134,0.14,-38],["quill","gold",0.249,6.993,-4.02,0.822,0.134,0.14,38],["gem","glow",0.0,6.8,-4.08,0.298,0.298,0.27,0],["soft","gold",4.38,5.49,-3.36,3.46,0.27,2.23,0],["soft","accent",4.38,5.65,-3.36,3.25,0.12,2,0],["ring","gold",4.38,7.93,-3,0.67,0.69,0.22,0],["gear","gold",4.38,6.8,-3.6,2.57,2.57,0.28,0],["coin","brass",4.38,6.8,-3.73,2.082,2.082,0.18,0],["coin","ink",4.38,6.8,-3.84,1.876,1.876,0.18,0],["box","ivory",4.38,7.597,-3.96,0.054,0.185,0.08,0],["box","ivory",4.778,7.49,-3.96,0.054,0.185,0.08,-30],["box","ivory",5.07,7.198,-3.96,0.054,0.185,0.08,-60],["box","ivory",5.177,6.8,-3.96,0.054,0.185,0.08,-90],["box","ivory",5.07,6.402,-3.96,0.054,0.185,0.08,-120],["box","ivory",4.778,6.11,-3.96,0.054,0.185,0.08,-150],["box","ivory",4.38,6.003,-3.96,0.054,0.185,0.08,-180],["box","ivory",3.982,6.11,-3.96,0.054,0.185,0.08,-210],["box","ivory",3.69,6.402,-3.96,0.054,0.185,0.08,-240],["box","ivory",3.583,6.8,-3.96,0.054,0.185,0.08,-270],["box","ivory",3.69,7.198,-3.96,0.054,0.185,0.08,-300],["box","ivory",3.982,7.49,-3.96,0.054,0.185,0.08,-330],["quill","gold",4.131,6.993,-4.02,0.822,0.134,0.14,-38],["quill","gold",4.629,6.993,-4.02,0.822,0.134,0.14,38],["gem","glow",4.38,6.8,-4.08,0.298,0.298,0.27,0]],"gate":[["soft","dark",-12.8,9,0,2.38,18,2.72,0],["soft","accent",-12.8,9,-1.37,1.57,12.4,0.22,0],["quill","glow",-12.8,9,-1.59,0.33,10.12,0.17,0],["soft","gold",-12.8,1.2,0,3.09,0.48,3.25,0],["soft","gold",-12.8,2.2,0,3.09,0.48,3.25,0],["soft","gold",-12.8,15.7,0,3.09,0.48,3.25,0],["soft","gold",-12.8,17.4,0,3.09,0.48,3.25,0],["gem","glow",-12.8,19.65,0,1.92,4.51,1.92,0],["gear","gold",-12.8,13.84,-1.82,3.64,3.64,0.28,0],["coin","brass",-12.8,13.84,-1.95,2.948,2.948,0.18,0],["coin","ink",-12.8,13.84,-2.06,2.657,2.657,0.18,0],["gem","glow",-12.8,13.84,-2.22,1.565,1.929,0.32,0],["soft","gold",-9.84,15.98,0,6.88,0.55,1.1,-34],["quill","gold",-8.16,18.56,0,8.5,1.16,1,0],["soft","dark",12.8,9,0,2.38,18,2.72,0],["soft","accent",12.8,9,-1.37,1.57,12.4,0.22,0],["quill","glow",12.8,9,-1.59,0.33,10.12,0.17,0],["soft","gold",12.8,1.2,0,3.09,0.48,3.25,0],["soft","gold",12.8,2.2,0,3.09,0.48,3.25,0],["soft","gold",12.8,15.7,0,3.09,0.48,3.25,0],["soft","gold",12.8,17.4,0,3.09,0.48,3.25,0],["gem","glow",12.8,19.65,0,1.92,4.51,1.92,0],["gear","gold",12.8,13.84,-1.82,3.64,3.64,0.28,0],["coin","brass",12.8,13.84,-1.95,2.948,2.948,0.18,0],["coin","ink",12.8,13.84,-2.06,2.657,2.657,0.18,0],["gem","glow",12.8,13.84,-2.22,1.565,1.929,0.32,0],["soft","gold",9.84,15.98,0,6.88,0.55,1.1,34],["quill","gold",8.16,18.56,0,8.5,1.16,1,0],["soft","dark",0,17,0,25.9,2.24,2.16,0],["box","gold",0,15.86,0,25.4,0.25,2.24,0],["soft","accent",0,17,-1.14,14.4,1.95,0.3,0],["quill","gold",-4.147,22.623,-0.47,6.19,1.124,0.41,-31],["quill","accent",-3.696,21.27,-0.47,5.349,1.124,0.41,-22],["quill","ivory",-3.245,19.918,-0.47,4.508,1.124,0.41,-13],["quill","gold",4.147,22.623,-0.47,6.19,1.124,0.41,31],["quill","accent",3.696,21.27,-0.47,5.349,1.124,0.41,22],["quill","ivory",3.245,19.918,-0.47,4.508,1.124,0.41,13],["gear","gold",0,21,-0.97,6.34,6.34,0.28,0],["coin","brass",0,21,-1.1,5.135,5.135,0.18,0],["coin","ink",0,21,-1.21,4.628,4.628,0.18,0],["box","ivory",0.0,22.965,-1.33,0.133,0.456,0.08,0],["box","ivory",0.983,22.702,-1.33,0.133,0.456,0.08,-30],["box","ivory",1.702,21.983,-1.33,0.133,0.456,0.08,-60],["box","ivory",1.965,21.0,-1.33,0.133,0.456,0.08,-90],["box","ivory",1.702,20.017,-1.33,0.133,0.456,0.08,-120],["box","ivory",0.983,19.298,-1.33,0.133,0.456,0.08,-150],["box","ivory",0.0,19.035,-1.33,0.133,0.456,0.08,-180],["box","ivory",-0.983,19.298,-1.33,0.133,0.456,0.08,-210],["box","ivory",-1.702,20.017,-1.33,0.133,0.456,0.08,-240],["box","ivory",-1.965,21.0,-1.33,0.133,0.456,0.08,-270],["box","ivory",-1.702,21.983,-1.33,0.133,0.456,0.08,-300],["box","ivory",-0.983,22.702,-1.33,0.133,0.456,0.08,-330],["quill","gold",-0.615,21.476,-1.39,2.029,0.33,0.14,-38],["quill","gold",0.615,21.476,-1.39,2.029,0.33,0.14,38],["gem","glow",0,21,-1.45,0.735,0.735,0.27,0]],"house":[["soft","dark",-4.54,6.55,-0.45,0.83,2.44,0.8,0],["gem","glow",-4.54,6.56,-1.04,0.78,1.52,0.71,0],["soft","gold",-4.54,5.39,-0.66,1.16,0.26,1.14,0],["soft","gold",-4.54,7.71,-0.66,1.16,0.26,1.14,0],["soft","dark",4.54,6.55,-0.45,0.83,2.44,0.8,0],["gem","glow",4.54,6.56,-1.04,0.78,1.52,0.71,0],["soft","gold",4.54,5.39,-0.66,1.16,0.26,1.14,0],["soft","gold",4.54,7.71,-0.66,1.16,0.26,1.14,0],["quill","gold",0,12.42,-0.39,10.61,0.48,0.41,0],["gear","gold",0,12.92,-0.72,2.11,2.11,0.28,0],["coin","brass",0,12.92,-0.85,1.709,1.709,0.18,0],["coin","ink",0,12.92,-0.96,1.54,1.54,0.18,0],["gem","glow",0,12.92,-1.12,0.907,1.118,0.32,0]],"plot":[["soft","dark",-5.52,2,0,1.24,4,1.24,0],["soft","accent",-5.52,2,-0.59,0.75,3.3,0.2,0],["soft","gold",-5.52,4,0,1.51,0.29,1.51,0],["gem","glow",-5.52,5.24,0,1.27,2.46,1.27,0],["gear","gold",-5.52,2.54,-0.79,1.81,1.81,0.28,0],["coin","brass",-5.52,2.54,-0.92,1.466,1.466,0.18,0],["coin","ink",-5.52,2.54,-1.03,1.321,1.321,0.18,0],["gem","glow",-5.52,2.54,-1.19,0.778,0.959,0.32,0],["soft","dark",5.52,2,0,1.24,4,1.24,0],["soft","accent",5.52,2,-0.59,0.75,3.3,0.2,0],["soft","gold",5.52,4,0,1.51,0.29,1.51,0],["gem","glow",5.52,5.24,0,1.27,2.46,1.27,0],["gear","gold",5.52,2.54,-0.79,1.81,1.81,0.28,0],["coin","brass",5.52,2.54,-0.92,1.466,1.466,0.18,0],["coin","ink",5.52,2.54,-1.03,1.321,1.321,0.18,0],["gem","glow",5.52,2.54,-1.19,0.778,0.959,0.32,0]],"tower":[["soft","ink",0,15,-4.57,8.63,17.24,0.67,0],["soft","gold",-4.07,14,-4.94,0.31,18.87,0.4,0],["quill","accent",-2.98,10.65,-4.96,0.66,7.73,0.31,0],["soft","gold",4.07,14,-4.94,0.31,18.87,0.4,0],["quill","accent",2.98,10.65,-4.96,0.66,7.73,0.31,0],["soft","gold",0,5.3,-4.83,9.6,0.39,1,0],["soft","gold",0,6.2,-4.83,9.6,0.39,1,0],["soft","gold",0,22.97,-4.83,9.6,0.39,1,0],["box","brass",0,11.83,-5.11,0.29,9.66,0.33,0],["gear","gold",0,8.54,-5.33,3.08,3.08,0.28,0],["coin","brass",0,8.54,-5.46,2.495,2.495,0.18,0],["coin","ink",0,8.54,-5.57,2.248,2.248,0.18,0],["gem","glow",0,8.54,-5.73,1.324,1.632,0.32,0],["gear","gold",0,18.68,-5.14,9.74,9.74,0.28,0],["coin","brass",0,18.68,-5.27,7.889,7.889,0.18,0],["coin","ink",0,18.68,-5.38,7.11,7.11,0.18,0],["box","ivory",0.0,21.699,-5.5,0.205,0.701,0.08,0],["box","ivory",1.51,21.295,-5.5,0.205,0.701,0.08,-30],["box","ivory",2.615,20.19,-5.5,0.205,0.701,0.08,-60],["box","ivory",3.019,18.68,-5.5,0.205,0.701,0.08,-90],["box","ivory",2.615,17.17,-5.5,0.205,0.701,0.08,-120],["box","ivory",1.51,16.065,-5.5,0.205,0.701,0.08,-150],["box","ivory",0.0,15.661,-5.5,0.205,0.701,0.08,-180],["box","ivory",-1.51,16.065,-5.5,0.205,0.701,0.08,-210],["box","ivory",-2.615,17.17,-5.5,0.205,0.701,0.08,-240],["box","ivory",-3.019,18.68,-5.5,0.205,0.701,0.08,-270],["box","ivory",-2.615,20.19,-5.5,0.205,0.701,0.08,-300],["box","ivory",-1.51,21.295,-5.5,0.205,0.701,0.08,-330],["quill","gold",-0.945,19.41,-5.56,3.117,0.506,0.14,-38],["quill","gold",0.945,19.41,-5.56,3.117,0.506,0.14,38],["gem","glow",0,18.68,-5.62,1.13,1.13,0.27,0]],"capsule":[["orb","accent",0,0,0,2.12,2.75,2.12,0],["soft","dark",0,-0.15,0,2.18,0.46,2.19,0],["ring","gold",0,1.38,0,0.68,0.68,0.22,0],["gear","gold",0,-0.17,-1.08,1.19,1.19,0.28,0],["coin","brass",0,-0.17,-1.21,0.964,0.964,0.18,0],["coin","ink",0,-0.17,-1.32,0.869,0.869,0.18,0],["gem","glow",0,-0.17,-1.48,0.512,0.631,0.32,0]],"banner":[["soft","dark",0,10,0,7,14.3,0.51,0],["box","accent",0,10,-0.28,5.76,12.72,0.15,0],["box","gold",0,3,-0.4,7.14,0.25,0.45,0],["box","gold",0,16.94,-0.4,7.14,0.25,0.45,0],["gem","gold",0,3,-0.5,5.4,4.35,0.32,0],["gear","gold",0,11.18,-0.52,5.42,5.42,0.28,0],["coin","brass",0,11.18,-0.65,4.39,4.39,0.18,0],["coin","ink",0,11.18,-0.76,3.957,3.957,0.18,0],["gem","glow",0,11.18,-0.92,2.331,2.873,0.32,0],["quill","ivory",0,6.88,-0.51,0.42,2.92,0.24,0]]}}]==])
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local shared = ReplicatedStorage:WaitForChild("Shared")
local data = require(shared:WaitForChild("GameData"))
local config = require(shared:WaitForChild("Config"))
local map = workspace:WaitForChild("Mapa")
local zones = map:WaitForChild("Zonas")
local plots = map:WaitForChild("Plots")
local scene = Instance.new("Folder")
scene.Name = "CiudadRelojera"
scene.Parent = workspace
local V, C, R = Vector3.new, CFrame.new, CFrame.Angles
local hex = Color3.fromHex
local palette = {}
for key,value in catalog.palette do palette[key] = hex(value) end
-- Las copias comparten la geometría de Companions, también en el menú.
local prototypes = {}
local library = script.Parent:WaitForChild("MallasRelojeras",15)
if library then
	for _,mesh in library:GetChildren() do prototypes[mesh.Name]=mesh end
end
scene:SetAttribute("Prototipos",library and #library:GetChildren() or 0)

local function part(parent,kind,tone,size,frame,color)
	local template = prototypes[kind]
	local p = template and template:Clone() or Instance.new("Part")
	if not template then
		if kind == "coin" or kind == "gear" or kind == "ring" then
			p.Shape = Enum.PartType.Cylinder
			size = V(size.Z,size.Y,size.X)
			frame *= R(0,math.pi/2,0)
		elseif kind == "orb" then
			local mesh = Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.Sphere
			mesh.Parent = p
		end
	end
	p.Anchored = true
	p.CanCollide,p.CanQuery,p.CanTouch,p.CastShadow = false,false,false,false
	p.Name = kind
	p.Size,p.CFrame = size,frame
	p.Color = tone=="accent" and color or palette[tone]
	p.Material = tone=="glow" and Enum.Material.Neon or
		(tone=="brass" or tone=="gold") and Enum.Material.Metal or Enum.Material.SmoothPlastic
	p.Parent = parent
	return p
end

-- Cuatro esferas sincronizadas con la hora UTC del servidor, sin replicar piezas.
local hands={}
local function tickClock()
	local now=workspace:GetServerTimeNow()
	for hand,v in hands do
		if not hand.Parent then hands[hand]=nil continue end
		local angle=(now%v.period)*math.pi*2/v.period
		hand.CFrame=v.center*R(0,0,angle)*C(0,v.offset,0)*R(0,0,math.pi/2)
	end
end
task.spawn(function()
	while script.Parent do
		tickClock()
		task.wait(script.Parent:GetAttribute("ReducirDetalle") and 1 or .25)
	end
end)

local function draw(parent,key,frame,tint,scale)
	scale = scale or 1
	for _,row in catalog.models[key] do
		local kind,tone,x,y,z,w,h,d,a = table.unpack(row)
		local obj=part(parent,kind,tone,V(w,h,d)*scale,frame*C(x*scale,y*scale,z*scale)*R(0,0,math.rad(a)),tint)
		if key=="tower" and kind=="quill" and tone=="gold" then
			local minute=x>0
			obj.Name=minute and "Minutero" or "Horario"
			obj.Size=V(minute and 3.12 or 2.2,minute and .26 or .4,.13)
			hands[obj]={center=frame*C(0,18.68,minute and -5.69 or -5.53),offset=minute and 1.28 or .83,period=minute and 3600 or 43200}
		end
	end
end

local function sign(parent,at,width,height,title)
	local panel = part(parent,"box","ink",V(width,height,.15),at)
	local face = Instance.new("SurfaceGui")
	face.Face = Enum.NormalId.Front
	face.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	face.PixelsPerStud = 32
	face.LightInfluence = 0
	face.MaxDistance = 143
	face.Parent = panel
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(.95,.86)
	label.Position = UDim2.fromScale(.025,.07)
	label.TextColor3 = palette.ivory
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.Text = title
	label.Parent = face
end

-- Las piezas se anclan a las posiciones del mapa original. El servidor controla
-- puertas, barreras, avisos de velocidad e interacciones.
local stores = {shop="0D927A",robux="B73974",pets="438749",boss="8550C1",carry="2368BA"}
local roofs = {"098D8F","3672C2","C1473A","2D9071","7B5BB0","CC6726"}
local live = {}
local wanted = {}
local function near(id,point,radius,build)
	local cam = workspace.CurrentCamera
	if not cam then return end
	if (cam.CFrame.Position-point).Magnitude > radius*(script.Parent:GetAttribute("ReducirDetalle") and .68 or 1)+(live[id] and 22 or 0) then return end
	wanted[id] = true
	if live[id] then return end
	local folder = Instance.new("Folder")
	folder.Name = id
	build(folder)
	folder.Parent = scene
	live[id] = folder
end

local function hub()
	near("Plaza",V(0,0,-70),215,function(f)
		local tower=Instance.new("Folder")
		tower.Name="RelojOriginal"
		tower.Parent=f
		for j=0,3 do draw(tower,"tower",C(0,0,-70)*R(0,j*math.pi/2,0),palette.accent) end
		task.spawn(function()
			local plaza=workspace:WaitForChild("PlazaViva",15)
			if not plaza then return end
			for _=1,80 do
				if plaza:GetAttribute("RelojListo") then tower:Destroy() return end
				if not tower.Parent then return end
				task.wait(.25)
			end
		end)
		for _,side in {-1,1} do
			for _,x in {23,60,99} do
				draw(f,"banner",C(side*x,0,11.45),side==1 and palette.accent or palette.berry)
			end
			for _,y in {1,17.4} do
				part(f,"box","gold",V(115,.35,.46),C(side*72,y,12.12))
			end
			for j=0,5 do
				local z=-9-j*8.6
				part(f,"gem","gold",V(.8,.08,1.9),C(side*6.76,.37,z))
			end
		end
		-- Coronación del arco de salida, alineada con el letrero de Atelier.
		part(f,"gear","gold",V(7.5,7.5,.7),C(0,21.24,12.61))
		part(f,"coin","ink",V(5.66,5.66,.35),C(0,21.24,12.05))
		part(f,"gem","glow",V(2.93,3.94,1.2),C(0,21.24,11.59))
	end)
	for _,base in game:GetService("CollectionService"):GetTagged("Station") do
		local id = base:GetAttribute("StationId")
		if base.Name~="Mostrador" or not stores[id] or not base:IsDescendantOf(map) then continue end
		local tint = hex(stores[id])
		local origin = base.CFrame*C(0,-base.Size.Y/2,0)
		near("Puesto_"..id,base.Position,162,function(f)
			draw(f,"crest",origin,tint)
			if id~="pets" then
				draw(f,"counter",origin,tint)
				draw(f,id,origin,tint)
			end
		end)
	end
	for _,plot in plots:GetChildren() do
		local floor = plot:FindFirstChild("Suelo")
		if not floor then continue end
		local index = tonumber(plot.Name:match("%d+"))
		local tint = hex(roofs[index] or roofs[1])
		near(plot.Name,floor.Position,142,function(f)
			local origin = floor.CFrame*C(0,-.3,0)
			draw(f,"plot",origin*C(0,0,-24),tint)
			for _,s in {-1,1} do
				draw(f,"banner",origin*C(s*13.35,2.2,18.77),tint,.42)
			end
		end)
	end
end

-- Ui mantiene Enabled en el requisito de velocidad. Limitar el cartel
-- secundario al caso en que el requisito está oculto.
local function formatGate(zone,gate,n)
	local post=zone:FindFirstChild("CartelZona")
	local label=gate:FindFirstChild("Rotulo")
	local zoneBill=post and post:FindFirstChild("Cartel")
	local requirement=label and label:FindFirstChild("Cartel")
	if zoneBill and requirement then
		zoneBill.Enabled = not requirement.Enabled
	end
	for _,bill in {requirement,zoneBill} do
		if not bill or bill:FindFirstChild("MarcoCiudad") then continue end
		bill.Size=UDim2.fromOffset(158,44)
		bill.MaxDistance=85
		bill.StudsOffset=Vector3.new(0,bill==requirement and 3.4 or 3.1,0)
		local plate=Instance.new("Frame")
		plate.Name="MarcoCiudad"
		plate.Size=UDim2.fromScale(1,1)
		plate.BackgroundColor3=palette.ink
		plate.BackgroundTransparency=.09
		plate.BorderSizePixel=0
		plate.ZIndex=0
		plate.Parent=bill
		local corner=Instance.new("UICorner")
		corner.CornerRadius=UDim.new(0,10)
		corner.Parent=plate
		local border=Instance.new("UIStroke")
		border.Color=bill==requirement and palette.gold or palette.glow
		border.Thickness=1.5
		border.Parent=plate
		for _,v in bill:GetChildren() do
			if v:IsA("TextLabel") then
				v.ZIndex=2
				v.Size=UDim2.new(.92,0,v.Size.Y.Scale,-3)
				v.Position+=UDim2.fromOffset(6,1)
				v.TextStrokeTransparency=1
				v.TextColor3=v.Position.Y.Scale==0 and palette.gold or palette.ivory
			end
		end
	end
end

local function districts()
	for _,zone in zones:GetChildren() do
		local n = tonumber(zone.Name:match("^Zona(%d+)_"))
		local info = data.Zones[n]
		if not info then continue end
		local color = info.color:Lerp(palette.ink,.19)
		local gate = zone:FindFirstChild("PuertaDeVelocidad")
		local barrier = gate and gate:FindFirstChild("Barrera")
		if barrier then
			formatGate(zone,gate,n)
			local z = barrier.Position.Z
			local depth = math.floor(config.ZONE_BASE_DEPTH*config.ZONE_DEPTH_GROWTH^(n-1))
			near("Portal"..n,V(0,0,z),185,function(f)
				-- La primera barrera está justo detrás de la salida.
				local frame = C(0,0,z+2.2)
				if n==1 then
					for _,s in {-1,1} do
						local at=frame*C(s*18,0,0)
						draw(f,"banner",at,color,.76)
						sign(f,at*C(0,5.28,-.53),3.82,1.28,"01")
					end
				else
					draw(f,"gate",frame,color)
					sign(f,frame*C(0,17,-1.41),13.83,1.66,string.format("%02d  ·  %s",n,info.name))
				end
			end)
			-- Hitos en los tramos largos, entre los conjuntos de viviendas.
			local focus = workspace.CurrentCamera.CFrame.Position.Z
			local step = math.floor((focus-z)/120)
			for j=math.max(1,step-1),math.min(step+1,math.floor((depth-46)/120)) do
				local at = C(0,0,z+120*j+13)
				near("Hito"..n.."_"..j,at.Position,145,function(f)
					for _,s in {-1,1} do
						local post = at*C(15.3*s,0,0)
						draw(f,"banner",post,color,.52)
						sign(f,post*C(0,3.45,-.46),2.6,1.2,string.format("%02d",n))
					end
				end)
			end
			if n==#data.Zones then
				local at = C(0,0,z+depth+5)
				near("Final",at.Position,195,function(f)
					draw(f,"gate",at,palette.gold)
					sign(f,at*C(0,17,-1.41),13.8,1.66,info.name)
				end)
			end
		end
		for i=1,4 do
			local house = zone:FindFirstChild("Casa"..i)
			local floor = house and house:FindFirstChild("Piso")
			local door = house and house:FindFirstChild("Puerta")
			if not floor or not door then continue end
			near("Casa"..n.."_"..i,door.Position,97,function(f)
				local front = Vector3.new(door.Position.X,0,door.Position.Z)
				local center = Vector3.new(floor.Position.X,0,floor.Position.Z)
				draw(f,"house",CFrame.lookAt(front,front+(front-center))*C(0,0,-1.55),color)
			end)
		end
	end
end

task.spawn(function()
	while scene.Parent do
		if workspace.CurrentCamera then
			table.clear(wanted)
			hub()
			districts()
			for id,f in live do
				if not wanted[id] then f:Destroy() live[id]=nil end
			end
		end
		task.wait(.36)
	end
end)
-- El menú original conserva el texto, las probabilidades, precios y acciones.
local gui = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("BuildAWatchUI")
local menu = gui:WaitForChild("Menu")
local list = menu:FindFirstChildOfClass("ScrollingFrame")
local title = menu:FindFirstChildWhichIsA("TextLabel")
local line = menu:FindFirstChild("LineaCabecera")
if not line then
	line=Instance.new("Frame")
	line.Name="LineaCabecera"
	line.Size=UDim2.new(1,-24,0,2)
	line.Position=UDim2.fromOffset(12,47)
	line.BorderSizePixel=0
	line.BackgroundTransparency=.35
	line.Parent=menu
end
local capsules = {brass="D68341", silver="9EC3DF", gold="FFB72F", cosmic="AA61FA"}
local themes = {
	{"Taller","FFD375"},{"Tienda Robux","FF93C6"},{"Tienda","7CE7AE"},
	{"Mochila","87C9FF"},{"Cronómetro","D2ABFF"},{"Criadero","A2ED92"},
	{"Premios","FFCA60"},{"Ruleta","FF9D81"},{"Ajustes","A2DDF0"},
	{"Velocidad","7EFFE8"},{"Tu plot","F2DA94"},
}
local function tint()
	for _,pair in themes do
		if string.find(title.Text,pair[1],1,true) then return hex(pair[2]) end
	end
	return palette.gold
end
local function theme()
	local color=tint()
	line.BackgroundColor3=color
	title.TextColor3=color
	local stroke = menu:FindFirstChildOfClass("UIStroke")
	if stroke then stroke.Color=color end
end
local function icon(owner,key,tone)
	local view=Instance.new("ViewportFrame")
	view.Name=key
	view.BackgroundTransparency=1
	view.Active=false
	view.Size=UDim2.fromOffset(48,48)
	view.Position=UDim2.fromOffset(-53,0)
	view.Ambient=Color3.fromRGB(185,186,207)
	view.LightColor=Color3.fromRGB(255,238,207)
	view.LightDirection=V(.5,-.75,.6)
	local camera=Instance.new("Camera")
	camera.FieldOfView=34
	camera.CFrame=CFrame.lookAt(V(1.72,1.22,-6.35),V(0,.11,0))
	camera.Parent=view
	view.CurrentCamera=camera
	draw(view,"capsule",CFrame.identity,tone)
	view.Parent=owner
end
local function style(row)
	if not row.Parent then return end
	local color=tint()
	if row:IsA("TextLabel") then
		if row.Text:sub(1,3)=="<b>" then row.TextColor3=color end
		return
	end
	if not row:IsA("Frame") or row.BackgroundTransparency==1 then return end
	local text=row:FindFirstChildOfClass("TextLabel")
	if not text or not row:FindFirstChildOfClass("UIListLayout") then return end
	for key,value in capsules do
		if not data.Eggs[key] or not string.find(text.Text,"<b>"..data.Eggs[key].name.."</b>",1,true) then continue end
		if text:FindFirstChild(key) then return end
		color=hex(value)
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft=UDim.new(0,55)
		pad.Parent=text
		local limit=Instance.new("UISizeConstraint")
		limit.MinSize=Vector2.new(0,49)
		limit.Parent=text
		icon(text,key,color)
		break
	end
	if not row:FindFirstChildOfClass("UIGradient") then
		local grad=Instance.new("UIGradient")
		grad.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(179,196,223))
		grad.Rotation=90
		grad.Parent=row
	end
	local border=row:FindFirstChildOfClass("UIStroke")
	if border then border.Color=color:Lerp(palette.ocean,.58) end
end
if list and title then
	title:GetPropertyChangedSignal("Text"):Connect(theme)
	list.ChildAdded:Connect(function(row) task.defer(style,row) end)
	menu:GetPropertyChangedSignal("Visible"):Connect(function()
		if menu.Visible then task.defer(theme) end
	end)
	theme()
	for _,row in list:GetChildren() do style(row) end
end
