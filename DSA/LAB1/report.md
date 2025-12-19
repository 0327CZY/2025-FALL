# LAB1的解题报告

## 2部分：关于黑盒测试
$设标准程序执行时间为T(n)$
### 2A
$则T(n) = 10n^2 \times 10^{-8} \le \frac{1}{2} = 0.5.$
$n \le \sqrt{\frac{1}{2 \times 10^{-7}}} = \sqrt{5 \times 10^6} = \sqrt{5} \times 10^6 \approx 2236. $
$验证2236 \times 2236 = 499696 < 5\times 10^7,2237 \times 2237 > 5 \times 10^7.$
$故n_{max} = 2236.$

### 2B
$T(n) = 20nlog_2n \times 10^{-8} \le 0.5.$
$即nlog_2n \le 2.5 \times 10^6.计f(x) = xlog_2x.$
$得n_{max} = 145746.$
## 3部分：
### 3A
$solution\_1.cpp的bug:每次输出完sum后未将sum归零。且时间效率过低，测试点有6个TLE。$
$solution\_2.cpp的bug:第一个问题同1，输出完sum后未将sum归零。$
$第二个问题：计算sum的公式中，$
$sum += rowsum[x + j][y + b] - rowsum[x + j][y];$
$rowsum的范围有问题，应改为$
$sum += rowsum[x + j][y + b-1] - rowsum[x + j][y-1];$
$第三个问题是sum的数据类型是int,这可能导致数据溢出，应改为long long.$
$对于solution\_1.cpp，deepseek可以找出所有问题；$
$对于问题二,deepseek可以找出sum未重置和列索引错误问题，不能找出int类型越界问题。$
$但是将按照deepseek的第一次建议调试后再次询问仍有问题，deepseek可以发现越界问题。$
$同时，两个程序都有一个潜在问题，matrix的大小开2000 \times 2000并不保险，因为程序从1开始填充矩阵。$

### 3B
$关于如何使用调试器单步执行程序：$
$1.在调试器中打开程序。$
$2.在程序中设置断点，即在需要调试的代码行上设置断点。$
$3.运行程序，程序将在断点处停止执行。$
$4.使用调试器的单步执行功能，可以逐行执行程序，观察变量的值和程序的执行流程。$
$5.在单步执行过程中，可以观察变量的值的变化，以及程序的执行流程。$
$6.在单步执行过程中，可以观察程序的执行流程，以及变量的值的变化。$
$调试器在编译过程中应该使用的编译选项：要加入-g选项$
如：g++ -g solution_1.cpp -o solution_1

### 3C
$time(0)返回的是当前的时间戳，而srand()生成一个随机序列。$
$每个时刻的时间不相同，保证了每次运行程序时，随机序列都不同。$
$进而确保每次生成的$n = rand()%91+ 10$是随机的。$

### 3D
$以程序注释的方式呈现各个system命令的作用。$
```cpp
#include <cstdio>
#include <cstdlib>
int main(){
    system("g++ rand_input.cpp -o rand_input");
    //编译rand_input.cpp并生成可执行文件rand_input
    system("g++ check_input.cpp -o check_input");
    //编译check_input.cpp并生成可执行文件check_input
    system("g++ solution_1.cpp -o solution_1");
    //编译solution_1.cpp并生成可执行文件solution_1
    system("g++ solution_2.cpp -o solution_2");
    //编译solution_2.cpp并生成可执行文件solution_2
    while(1){
        system("./rand_input > rand.in");
        //运行rand_input，并将输出重定向到rand.in
        if(system("./check_input < rand.in")!=0){
            //运行check_input，并将rand.in作为输入，如果返回值不为0，则说明输入无效
            printf("invalid input!\n");
            break;
        }
    system("g++ solution_2.cpp -o solution_2");
    //编译solution_2.cpp并生成可执行文件solution_2
    while(1){
        system("./rand_input > rand.in");
        //运行rand_input，并将输出重定向到rand.in
        if(system("./check_input < rand.in")!=0){
            //运行check_input，并将rand.in作为输入，如果返回值不为0，则说明输入无效
            printf("invalid input!\n");
            break;
        }
        system("./solution_1 < rand.in > 1.out");
        //运行solution_1，并将rand.in作为输入，将输出重定向到1.out
        system("./solution_2 < rand.in > 2.out");
        //运行solution_2，并将rand.in作为输入，将输出重定向到2.out
        if(system("diff 1.out 2.out")!=0){
            //运行diff命令，比较1.out和2.out，如果返回值不为0，则说明输出不同
            printf("different output!\n");
            break;
        }
    }
    return 0;
}}
```

### 3E
$最大数值sum_{max} = 2000 \times 2000 \times 10^5 = 4 \times 10^{11} > INT\_MAX$
$因此，sum的数据类型应改为$long long。

## 4部分
### 4A
$通过一个数组presum[i][j]来存储矩阵A的前缀和，即A[0][0]到A[i][j]的和。$
$这样，对于每次查询的x,y,a,b,使用$
presum[a+x-1][b+y-1] - presum[a+x-1][y-1] - presum[x-1][b+y-1] + presum[x-1][y-1];
$来计算对应矩阵的元素和。$
$实现了每次询问的复杂度为O(1).$

### 4B
$每个程序执行5次，记录每次的执行时间，同时舍弃掉偏差过大的数据取平均值。$
$同时，为避免终端输入输出时间过长带来的误差，输入输出方式采用文件方式。$
$第一组构造数据的(m,n,q)为(2,2,3).$
$solution\_1的5次执行时间(单位:毫秒)：1.062,0.806,1.012,0.000,0.000.$
$舍弃掉0.000的平均值为：0.942.$
$solution\_2的5次执行时间(单位:毫秒)：1.006,2.140,1.129,1.016,1.014.$
$舍弃掉2.140的平均值为：1.070.$
$solution\_3的5次执行时间(单位:毫秒)：1.003,0.000,1.320,0.000,0.996.$
$舍弃掉0.000的平均值为：1.040.$
$可以看到这组数据中solution\_3的执行时间甚至没有solution\_1快。$

$第二组构造数据的(m,n,q)为(1999,1999,20000).$
$solution\_1的5次执行时间(单位:秒)：12.43,12.34,12.46,12.47,12.80.$
$平均值为：12.47.$
$solution\_2的5次执行时间(单位:秒)：0.2000,0.2087,0.2011,0.2146,0.2006$
$平均值为：0.2050.$
$solution\_3的5次执行时间(单位:秒)：0.05526,0.05465,0.06244,0.05483,0.06069$
$平均值为：0.05757.$

### 4C
$在生成数据的过程中，发现当10 \le m,n时，3的运行时间就能显著高于1.$
$要使3的运行时间显著少于2，一般要求1000 \le m,n,且1000 \le q,且a,b的值不能极端小。$

## 5部分
### 5A
```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>矩阵前缀和算法可视化</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4361ee;
            --secondary: #3a0ca3;
            --accent: #7209b7;
            --light: #f8f9fa;
            --dark: #212529;
            --success: #4cc9f0;
            --warning: #f72585;
            --info: #4895ef;
            --background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: var(--background);
            color: var(--dark);
            line-height: 1.6;
            padding: 20px;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.97);
            border-radius: 20px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
            overflow: hidden;
        }
        
        header {
            background: linear-gradient(to right, var(--primary), var(--secondary));
            color: white;
            padding: 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 60%);
            transform: rotate(30deg);
        }
        
        h1 {
            font-size: 3rem;
            margin-bottom: 15px;
            position: relative;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }
        
        .subtitle {
            font-size: 1.3rem;
            opacity: 0.9;
            margin-bottom: 10px;
            position: relative;
        }
        
        .content {
            display: flex;
            flex-wrap: wrap;
            padding: 30px;
        }
        
        .explanation {
            flex: 1;
            min-width: 350px;
            padding: 25px;
            background: #f9f9ff;
            border-radius: 15px;
            margin-right: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .visualization {
            flex: 2;
            min-width: 500px;
            padding: 25px;
            display: flex;
            flex-direction: column;
            align-items: center;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .matrix-container {
            margin: 25px 0;
            overflow-x: auto;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        table {
            border-collapse: collapse;
            margin: 20px 0;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }
        
        th, td {
            width: 60px;
            height: 60px;
            text-align: center;
            font-weight: bold;
            transition: all 0.3s ease;
            position: relative;
        }
        
        th {
            background: var(--secondary);
            color: white;
            font-size: 1.1rem;
        }
        
        td {
            background-color: #f0f4ff;
            border: 2px solid #d0d8ff;
            font-size: 1.2rem;
        }
        
        .matrix-label {
            font-weight: bold;
            margin-bottom: 10px;
            color: var(--secondary);
            font-size: 1.2rem;
            display: flex;
            align-items: center;
        }
        
        .matrix-label i {
            margin-right: 10px;
            color: var(--accent);
        }
        
        .highlight {
            background-color: var(--warning);
            color: white;
            transform: scale(1.05);
            box-shadow: 0 0 15px rgba(247, 37, 133, 0.4);
            z-index: 1;
        }
        
        .input-area {
            background: linear-gradient(to right, #f0f4ff, #e6eeff);
            padding: 25px;
            border-radius: 15px;
            margin: 25px 0;
            width: 100%;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            flex: 1;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: var(--secondary);
            font-size: 1.1rem;
        }
        
        input, select {
            width: 100%;
            padding: 14px;
            border: 2px solid #d0d8ff;
            border-radius: 10px;
            font-size: 1.1rem;
            transition: all 0.3s;
        }
        
        input:focus, select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.3);
            outline: none;
        }
        
        button {
            background: linear-gradient(to right, var(--primary), var(--accent));
            color: white;
            border: none;
            padding: 16px 25px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 1.1rem;
            font-weight: bold;
            transition: all 0.3s;
            width: 100%;
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        button:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(67, 97, 238, 0.4);
        }
        
        button:active {
            transform: translateY(0);
        }
        
        .result {
            margin-top: 25px;
            padding: 20px;
            background: linear-gradient(to right, #4cc9f0, #4361ee);
            border-radius: 10px;
            font-size: 1.3rem;
            text-align: center;
            color: white;
            font-weight: bold;
            display: none;
            box-shadow: 0 5px 15px rgba(76, 201, 240, 0.4);
        }
        
        .code-block {
            background: #2d3436;
            color: #f5f6fa;
            padding: 25px;
            border-radius: 15px;
            margin: 25px 0;
            overflow-x: auto;
            font-family: 'Fira Code', monospace;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .formula {
            font-size: 1.3rem;
            text-align: center;
            margin: 25px 0;
            padding: 20px;
            background: linear-gradient(to right, #f0f4ff, #e6eeff);
            border-radius: 10px;
            font-family: 'Fira Code', monospace;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .algorithm-steps {
            margin: 25px 0;
        }
        
        .step {
            display: flex;
            margin-bottom: 20px;
            align-items: flex-start;
        }
        
        .step-number {
            background: var(--primary);
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            flex-shrink: 0;
            font-weight: bold;
            box-shadow: 0 3px 10px rgba(67, 97, 238, 0.3);
        }
        
        .step-content {
            flex: 1;
        }
        
        footer {
            text-align: center;
            padding: 30px;
            background: linear-gradient(to right, var(--primary), var(--secondary));
            color: white;
        }
        
        @media (max-width: 992px) {
            .content {
                flex-direction: column;
            }
            
            .explanation {
                margin-right: 0;
                margin-bottom: 30px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 15px;
            }
        }
        
        .tooltip {
            position: relative;
            display: inline-block;
            border-bottom: 2px dotted var(--primary);
            cursor: help;
        }
        
        .tooltip .tooltiptext {
            visibility: hidden;
            width: 250px;
            background-color: var(--dark);
            color: #fff;
            text-align: center;
            border-radius: 6px;
            padding: 10px;
            position: absolute;
            z-index: 1;
            bottom: 125%;
            left: 50%;
            margin-left: -125px;
            opacity: 0;
            transition: opacity 0.3s;
            font-weight: normal;
            font-size: 0.9rem;
        }
        
        .tooltip:hover .tooltiptext {
            visibility: visible;
            opacity: 1;
        }
        
        .complexity {
            display: flex;
            justify-content: space-around;
            margin: 25px 0;
        }
        
        .complexity-item {
            text-align: center;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            flex: 1;
            margin: 0 10px;
        }
        
        .complexity-value {
            font-size: 1.8rem;
            font-weight: bold;
            color: var(--primary);
            margin: 10px 0;
        }
        
        .query-container {
            width: 100%;
            margin-top: 20px;
        }
        
        .query-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 15px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }
        
        .query-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        
        .query-result {
            font-weight: bold;
            color: var(--primary);
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1><i class="fas fa-calculator"></i> 矩阵前缀和算法可视化</h1>
            <p class="subtitle">理解二维前缀和的计算原理与应用场景</p>
            <p>通过交互式演示深入掌握子矩阵求和的高效算法</p>
        </header>
        
        <div class="content">
            <div class="explanation">
                <h2><i class="fas fa-lightbulb"></i> 算法原理</h2>
                <p>二维前缀和是一种预处理技术，用于快速计算矩阵中任意子矩阵的元素和。</p>
                
                <div class="formula">
                    presum[i][j] = presum[i-1][j] + presum[i][j-1] - presum[i-1][j-1] + matrix[i][j]
                </div>
                
                <p>查询子矩阵(x, y)到(a, b)的和公式：</p>
                <div class="formula">
                    sum = presum[a][b] - presum[a][y-1] - presum[x-1][b] + presum[x-1][y-1]
                </div>
                
                <div class="algorithm-steps">
                    <h3><i class="fas fa-list-ol"></i> 算法步骤</h3>
                    
                    <div class="step">
                        <div class="step-number">1</div>
                        <div class="step-content">
                            <strong>预处理阶段</strong>
                            <p>计算每个位置(i, j)的前缀和，表示从(0,0)到(i,j)的子矩阵和</p>
                        </div>
                    </div>
                    
                    <div class="step">
                        <div class="step-number">2</div>
                        <div class="step-content">
                            <strong>查询阶段</strong>
                            <p>使用预处理的前缀和矩阵，通过O(1)时间计算任意子矩阵和</p>
                        </div>
                    </div>
                    
                    <div class="step">
                        <div class="step-number">3</div>
                        <div class="step-content">
                            <strong>公式解释</strong>
                            <p>通过包含/排除原理，用四个角的前缀和计算出任意矩形区域的和</p>
                        </div>
                    </div>
                </div>
                
                <div class="complexity">
                    <div class="complexity-item">
                        <div>预处理时间复杂度</div>
                        <div class="complexity-value">O(n*m)</div>
                        <div>n和m是矩阵维度</div>
                    </div>
                    
                    <div class="complexity-item">
                        <div>查询时间复杂度</div>
                        <div class="complexity-value">O(1)</div>
                        <div>每次查询时间</div>
                    </div>
                </div>
                
                <h3><i class="fas fa-code"></i> 代码实现</h3>
                <div class="code-block">
                    <pre>// 预处理代码
for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= m; j++) {
        presum[i][j] = presum[i-1][j] + presum[i][j-1] 
                      - presum[i-1][j-1] + matrix[i][j];
    }
}

// 查询代码
long long querySum(int x, int y, int a, int b) {
    return presum[a][b] - presum[a][y-1] 
           - presum[x-1][b] + presum[x-1][y-1];
}</pre>
                </div>
            </div>
            
            <div class="visualization">
                <h2><i class="fas fa-eye"></i> 交互式演示</h2>
                
                <div class="input-area">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="matrixSize">
                                <i class="fas fa-expand"></i> 矩阵大小 (n × m):
                            </label>
                            <input type="text" id="matrixSize" value="5x5" placeholder="例如: 5x5">
                        </div>
                        
                        <div class="form-group">
                            <label for="queryCount">
                                <i class="fas fa-question-circle"></i> 询问次数:
                            </label>
                            <select id="queryCount">
                                <option value="1">1次询问</option>
                                <option value="2">2次询问</option>
                                <option value="3" selected>3次询问</option>
                                <option value="4">4次询问</option>
                                <option value="5">5次询问</option>
                            </select>
                        </div>
                    </div>
                    
                    <div id="queryInputs">
                        <!-- 查询输入区域将由JavaScript动态生成 -->
                    </div>
                    
                    <button onclick="updateVisualization()">
                        <i class="fas fa-calculator"></i> 计算所有查询
                    </button>
                </div>
                
                <div class="matrix-container">
                    <div class="matrix-label">
                        <i class="fas fa-th"></i> 原始矩阵
                    </div>
                    <div id="originalMatrix"></div>
                    
                    <div class="matrix-label">
                        <i class="fas fa-layer-group"></i> 前缀和矩阵
                    </div>
                    <div id="prefixSumMatrix"></div>
                </div>
                
                <div class="query-container" id="queryResults">
                    <!-- 查询结果将由JavaScript动态生成 -->
                </div>
            </div>
        </div>
        
        <footer>
            <p>矩阵前缀和算法可视化 &copy; 2023 | 计算机科学教育工具</p>
        </footer>
    </div>

    <script>
        // 全局变量
        let currentMatrix = [];
        let currentPresum = [];
        
        // 初始化查询输入区域
        function initQueryInputs() {
            const queryCount = parseInt(document.getElementById('queryCount').value);
            const queryInputsContainer = document.getElementById('queryInputs');
            
            queryInputsContainer.innerHTML = '';
            
            for (let i = 1; i <= queryCount; i++) {
                const queryDiv = document.createElement('div');
                queryDiv.className = 'form-group';
                queryDiv.innerHTML = `
                    <label for="query${i}">
                        <i class="fas fa-search"></i> 查询 ${i} (x,y,a,b):
                    </label>
                    <input type="text" id="query${i}" value="${i === 1 ? '2,2,4,4' : '1,1,3,3'}" placeholder="例如: 2,2,3,3">
                `;
                queryInputsContainer.appendChild(queryDiv);
            }
        }
        
        // 生成示例矩阵
        function generateMatrix(n, m) {
            let matrix = [];
            for (let i = 0; i < n; i++) {
                matrix[i] = [];
                for (let j = 0; j < m; j++) {
                    matrix[i][j] = Math.floor(Math.random() * 10) + 1;
                }
            }
            return matrix;
        }
        
        // 计算前缀和矩阵
        function calculatePrefixSum(matrix) {
            const n = matrix.length;
            const m = matrix[0].length;
            let presum = Array.from(Array(n+1), () => new Array(m+1).fill(0));
            
            for (let i = 1; i <= n; i++) {
                for (let j = 1; j <= m; j++) {
                    presum[i][j] = presum[i-1][j] + presum[i][j-1] - presum[i-1][j-1] + matrix[i-1][j-1];
                }
            }
            
            return presum;
        }
        
        // 查询子矩阵和
        function querySubmatrixSum(presum, x, y, a, b) {
            // 注意：这里假设x,y,a,b是从1开始的索引，且包含边界
            return presum[a][b] - presum[a][y-1] - presum[x-1][b] + presum[x-1][y-1];
        }
        
        // 渲染矩阵表格
        function renderMatrixTable(matrix, title, highlightCells = []) {
            let tableHTML = `<table>`;
            
            // 添加表头（列索引）
            tableHTML += `<tr><th></th>`;
            for (let j = 0; j < matrix[0].length; j++) {
                tableHTML += `<th>${j+1}</th>`;
            }
            tableHTML += `</tr>`;
            
            for (let i = 0; i < matrix.length; i++) {
                tableHTML += `<tr>`;
                // 添加行索引
                tableHTML += `<th>${i+1}</th>`;
                
                for (let j = 0; j < matrix[i].length; j++) {
                    const isHighlight = highlightCells.some(cell => cell[0] === i && cell[1] === j);
                    tableHTML += `<td class="${isHighlight ? 'highlight' : ''}">${matrix[i][j]}</td>`;
                }
                tableHTML += `</tr>`;
            }
            tableHTML += `</table>`;
            return tableHTML;
        }
        
        // 更新可视化
        function updateVisualization() {
            const sizeInput = document.getElementById('matrixSize').value;
            const queryCount = parseInt(document.getElementById('queryCount').value);
            
            const [n, m] = sizeInput.split('x').map(Number);
            
            if (!n || !m) {
                alert('请输入有效的矩阵大小！');
                return;
            }
            
            // 生成矩阵
            currentMatrix = generateMatrix(n, m);
            document.getElementById('originalMatrix').innerHTML = renderMatrixTable(
                currentMatrix, 
                '原始矩阵'
            );
            
            // 计算前缀和
            currentPresum = calculatePrefixSum(currentMatrix);
            // 移除第一行和第一列（全0）用于显示
            const displayPresum = currentPresum.slice(1).map(row => row.slice(1));
            document.getElementById('prefixSumMatrix').innerHTML = renderMatrixTable(
                displayPresum,
                '前缀和矩阵'
            );
            
            // 处理所有查询
            processAllQueries();
        }
        
        // 处理所有查询
        function processAllQueries() {
            const queryCount = parseInt(document.getElementById('queryCount').value);
            const queryResultsContainer = document.getElementById('queryResults');
            
            queryResultsContainer.innerHTML = '';
            
            let allHighlightCells = [];
            
            for (let i = 1; i <= queryCount; i++) {
                const queryInput = document.getElementById(`query${i}`).value;
                const [x, y, a, b] = queryInput.split(',').map(Number);
                
                if (!x || !y || !a || !b) {
                    alert(`查询 ${i} 参数无效！`);
                    return;
                }
                
                if (x > a || y > b || x < 1 || y < 1 || a > currentMatrix.length || b > currentMatrix[0].length) {
                    alert(`查询 ${i} 参数超出矩阵范围！`);
                    return;
                }
                
                // 计算结果
                const result = querySubmatrixSum(currentPresum, x, y, a, b);
                
                // 收集高亮单元格
                const highlightCells = Array.from({length: a-x+1}, (_, i) => 
                    Array.from({length: b-y+1}, (_, j) => [x-1+i, y-1+j])
                ).flat();
                
                allHighlightCells = [...allHighlightCells, ...highlightCells];
                
                // 创建查询结果元素
                const queryItem = document.createElement('div');
                queryItem.className = 'query-item';
                queryItem.innerHTML = `
                    <div class="query-header">
                        <div>查询 ${i}: (${x},${y}) 到 (${a},${b})</div>
                        <div class="query-result">结果: ${result}</div>
                    </div>
                `;
                
                queryResultsContainer.appendChild(queryItem);
            }
            
            // 更新矩阵显示，高亮所有查询区域
            document.getElementById('originalMatrix').innerHTML = renderMatrixTable(
                currentMatrix, 
                '原始矩阵',
                allHighlightCells
            );
        }
        
        // 初始化页面
        window.onload = function() {
            initQueryInputs();
            updateVisualization();
            
            // 添加事件监听器
            document.getElementById('queryCount').addEventListener('change', initQueryInputs);
        };
    </script>
</body>
</html>
```
$以上是deepseek生成的html代码，运行后截图如下：$
![](https://upload-images.jianshu.io/upload_images/30344742-f8074df8fefcc634.png?imageMogr2/auto-orient/strip%7CimageView2/2/w/1240)
