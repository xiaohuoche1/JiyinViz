// JVVertex.h — 帧几何构建（纯 C，零 GL / 零 UIKit，可离线测试与软光栅预览）
//
// 形态对照参考视频：**单层等距方块柱**，不是多层堆叠。
//   · 每列一根柱子，由若干等大的圆角方块从基线向上码起
//   · 柱高随频带能量变化，中央隆起成丘
//   · 基线下是密集的细碎倒影丝，越靠基线越亮
//   · 上方飘着绿色光粒
//
// 顶点布局（12 float）：x,y | lx,ly | sx,sy | rad | r,g,b | shade | mode
//   sx<=0 表示不做 SDF，按纯三角形填充
//
// 作者：季伯腾
#ifndef JV_VERTEX_H
#define JV_VERTEX_H

#include "JVModel.h"

#define JV_VERT_FLOATS  12
#define JV_VERTS_QUAD    6
#define JV_VERTS_CUBE   18   /* 3 个面 × 6 */

#define JV_MAX_BLOCK_VERTS    48000
#define JV_MAX_THREAD_VERTS    9000
#define JV_MAX_PART_VERTS       600

typedef struct {
    float x, y;
    float lx, ly;
    float sx, sy;
    float rad;
    float r, g, b;
    float shade;
    float mode;
} JVVert;

typedef struct {
    JVVert *blocks;      int blockCap,    blockCount;
    JVVert *threads;     int threadCap,   threadCount;
    JVVert *particles;   int particleCap, particleCount;

    float baselineY;
    int   truncated;
} JVDraw;

typedef struct {
    int   bars;
    int   blocks;
    int   threads;
    int   particles;
    float maxH;
    float baselineY;
    int   truncated;
} JVStats;

typedef struct {
    float reflDepth;
    float barMaxFrac;
    float baselineFrac;
    float gap;
    float blockWidthFrac;
    float depthFrac;
    int   threadPerBand;
    int   particleCount;
    int   stacks;
} JVBuildCfg;

JVBuildCfg JVBuildDefaultCfg(void);

void JVDrawInit(JVDraw *d,
                JVVert *bv, int bcap,
                JVVert *tv, int tcap,
                JVVert *pv, int pcap);

int  JVBuildFrame(const JVModel *m, float viewW, float viewH,
                  const JVBuildCfg *cfg, JVDraw *out);

int  JVMeasureFrame(const JVModel *m, float viewW, float viewH,
                    const JVBuildCfg *cfg, JVStats *st);

JVRGB JVBuildBlockColor(int palette, int row, int rows, float h, float upT);
float JVBuildFaceShade(int face);

unsigned int JVRandNext(unsigned int *s);
float        JVRandUnit(unsigned int *s);

#endif